// Verify AgePad's quit lifecycle primitives:
// 1. SteamEngineHost: AgePadEngineShutdown() logs off Steam, stops the frame
//    pump thread cleanly, and is idempotent.
// 2. Clean exit timeout guard: a normal exit preserves its exit code without
//    triggering the timeout, while a deadlocked exit/static-destructor path
//    logs DE_EXIT_TIMEOUT and finishes via _exit(0) within the timeout bound.
#import <Foundation/Foundation.h>
#include <assert.h>
#include <pthread.h>
#include <stdatomic.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/wait.h>
#include <time.h>
#include <unistd.h>

#include "../port/steam-engine/SteamEngineHost.c"

static _Atomic int MockRunFrames;
static _Atomic int MockLogOffCalls;
static void MockRunFrame(void *engine) { (void)engine; atomic_fetch_add(&MockRunFrames, 1); }
static void MockLogOff(void *user) { (void)user; atomic_fetch_add(&MockLogOffCalls, 1); }

static void TestSteamEngineShutdown(void) {
    // Calling shutdown before engine start must be a no-op.
    AgePadEngineShutdown();
    assert(atomic_load(&MockLogOffCalls) == 0);

    static void *engineVtable[24];
    static void *userVtable[4];
    engineVtable[19] = (void *)MockRunFrame;
    userVtable[0] = (void *)MockLogOff;
    void *fakeEngineObj = (void *)engineVtable;
    void *fakeUserObj = (void *)userVtable;

    Engine = &fakeEngineObj;
    User = &fakeUserObj;
    Method.logOff = 0;
    atomic_store(&PumpStop, false);
    atomic_store(&PumpStopped, false);
    atomic_store(&EngineShuttingDown, false);
    atomic_store(&EngineStarted, true);

    pthread_t thread;
    assert(pthread_create(&thread, NULL, Pump, NULL) == 0);
    pthread_detach(thread);

    for (int i = 0; i < 50 && atomic_load(&MockRunFrames) < 2; i++) usleep(10000);
    assert(atomic_load(&MockRunFrames) >= 2);

    AgePadEngineShutdown();
    assert(atomic_load(&MockLogOffCalls) == 1);
    assert(atomic_load(&PumpStopped) == true);
    int framesAfterStop = atomic_load(&MockRunFrames);
    usleep(30000);
    assert(atomic_load(&MockRunFrames) == framesAfterStop);

    // Idempotent second call must not log off again.
    AgePadEngineShutdown();
    assert(atomic_load(&MockLogOffCalls) == 1);
}

// Mirror of LoaderProbe.m's bounded exit-timeout guard so we can exercise both
// normal exits and deadlocked-destructor exits in isolated child processes.
static unsigned TestExitTimeoutSeconds(void) {
    const char *text = getenv("AGEPAD_EXIT_TIMEOUT_SECONDS");
    if (!text || !*text) return 3;
    char *end = NULL;
    long seconds = strtol(text, &end, 10);
    if (!end || *end || seconds < 1) return 1;
    return seconds > 30 ? 30 : (unsigned)seconds;
}
static void *TestExitTimeoutLoop(void *unused) {
    (void)unused;
    unsigned timeout = TestExitTimeoutSeconds();
    sleep(timeout);
    char line[128];
    int n = snprintf(line, sizeof line, "DE_EXIT_TIMEOUT seconds=%u forcing=_exit\n", timeout);
    if (n > 0) write(STDERR_FILENO, line, (size_t)n);
    fflush(NULL);
    _exit(0);
    return NULL;
}
static void TestExitGuard(void) {
    pthread_t guard;
    if (pthread_create(&guard, NULL, TestExitTimeoutLoop, NULL) == 0) pthread_detach(guard);
}
static void TestDeadlockingDestructor(void) {
    for (;;) pause();
}

static void TestBoundedExitGuard(void) {
    // Case 1: Normal exit preserves its exit code and finishes well before timeout.
    {
        pid_t pid = fork();
        assert(pid >= 0);
        if (pid == 0) {
            setenv("AGEPAD_EXIT_TIMEOUT_SECONDS", "2", 1);
            atexit(TestExitGuard);
            exit(42);
        }
        int status = 0;
        assert(waitpid(pid, &status, 0) == pid);
        assert(WIFEXITED(status) && WEXITSTATUS(status) == 42);
    }
    // Case 2: Deadlocked atexit/destructor triggers DE_EXIT_TIMEOUT and exits cleanly.
    {
        int pipefd[2];
        assert(pipe(pipefd) == 0);
        struct timespec start, end;
        clock_gettime(CLOCK_MONOTONIC, &start);
        pid_t pid = fork();
        assert(pid >= 0);
        if (pid == 0) {
            close(pipefd[0]);
            dup2(pipefd[1], STDERR_FILENO);
            close(pipefd[1]);
            setenv("AGEPAD_EXIT_TIMEOUT_SECONDS", "1", 1);
            // LIFO order: TestExitGuard runs first, then TestDeadlockingDestructor hangs.
            atexit(TestDeadlockingDestructor);
            atexit(TestExitGuard);
            exit(0);
        }
        close(pipefd[1]);
        char buf[512] = {0};
        ssize_t total = 0, n = 0;
        while ((n = read(pipefd[0], buf + total, sizeof(buf) - 1 - (size_t)total)) > 0) total += n;
        close(pipefd[0]);
        int status = 0;
        assert(waitpid(pid, &status, 0) == pid);
        clock_gettime(CLOCK_MONOTONIC, &end);
        double elapsed = (double)(end.tv_sec - start.tv_sec) + (double)(end.tv_nsec - start.tv_nsec) / 1e9;
        assert(WIFEXITED(status) && WEXITSTATUS(status) == 0);
        assert(strstr(buf, "DE_EXIT_TIMEOUT seconds=1 forcing=_exit") != NULL);
        assert(elapsed >= 0.8 && elapsed < 3.5);
    }
}

int main(void) {
    @autoreleasepool {
        TestSteamEngineShutdown();
        TestBoundedExitGuard();
        printf("PASS: Steam engine shutdown stops pump and logs off; bounded exit guard preserves normal exit and breaks deadlocked teardown\n");
    }
    return 0;
}
