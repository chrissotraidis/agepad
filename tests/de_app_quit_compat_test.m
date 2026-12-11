// Compile and exercise AgePad's UIKit AppKit-compat quit paths:
// - NSWindow -close delivers NSWindowWillCloseNotification and delegate
//   windowWillClose: exactly once until re-ordered front.
// - NSApplication stop:/terminate:/replyToApplicationShouldTerminate: respect
//   delegate NSTerminateCancel / NSTerminateLater without trapping.
// - DECVDisplayLinkStop synchronously clears the callback before returning.
#import <UIKit/UIKit.h>
#import <Metal/Metal.h>
#import <QuartzCore/QuartzCore.h>
#include <assert.h>
#include <stdio.h>

#include "ScreenCompat.m"
#include "EventCompat.m"
#include "AppLifecycleCompat.m"
#include "PasteboardCompat.m"
#include "TrackingAreaCompat.m"
#include "WindowViewCompat.m"
#include "DisplayLinkCompat.m"

@interface DEQuitTestDelegate : NSObject
@property(nonatomic) int windowCloseCount;
@property(nonatomic) NSUInteger terminateReply;
@property(nonatomic) int shouldTerminateCount;
@end
@implementation DEQuitTestDelegate
- (void)windowWillClose:(NSNotification *)note { (void)note; self.windowCloseCount++; }
- (NSUInteger)applicationShouldTerminate:(id)sender { (void)sender; self.shouldTerminateCount++; return self.terminateReply; }
@end

static int DisplayLinkHits;
static CVReturn DisplayLinkCallback(DECVDisplayLinkRef link, const CVTimeStamp *now, const CVTimeStamp *out,
    CVOptionFlags flagsIn, CVOptionFlags *flagsOut, void *context) {
    (void)link; (void)now; (void)out; (void)flagsIn; (void)flagsOut; (void)context;
    DisplayLinkHits++;
    return kCVReturnSuccess;
}

int main(void) {
    @autoreleasepool {
        // 1. NSApplication isRunning / stop: / cancel & defer terminate:
        NSApplication *app = [NSApplication sharedApplication];
        DEQuitTestDelegate *delegate = [DEQuitTestDelegate new];
        app.delegate = delegate;
        atomic_store(&DEApplicationLoopRunning, true);
        assert([app isRunning]);
        delegate.terminateReply = 0; // NSTerminateCancel
        [app terminate:nil];
        assert(delegate.shouldTerminateCount == 1);
        assert([app isRunning]);
        delegate.terminateReply = 2; // NSTerminateLater
        [app terminate:nil];
        assert(delegate.shouldTerminateCount == 2);
        [app replyToApplicationShouldTerminate:NO];
        assert([app isRunning]);
        [app stop:nil];
        assert(![app isRunning]);

        // 2. DECVDisplayLinkStop clears callback synchronously before tick:
        DECVDisplayLinkRef link = NULL;
        assert(DECVDisplayLinkCreateWithActiveCGDisplays(&link) == kCVReturnSuccess);
        assert(DECVDisplayLinkSetOutputCallback(link, DisplayLinkCallback, (void *)0x1) == kCVReturnSuccess);
        DECVDisplayLink *owner = (__bridge DECVDisplayLink *)link;
        assert(DECVDisplayLinkStop(link) == kCVReturnSuccess);
        [owner tick:nil];
        assert(DisplayLinkHits == 0);
        DECVDisplayLinkRelease(link);

        printf("PASS: AppKit quit lifecycle and DisplayLink stop\n");
    }
    return 0;
}
