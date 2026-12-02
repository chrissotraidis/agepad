# Building AgePad

AgePad builds on an Apple silicon Mac with Xcode, from this repository plus your own Steam
install. The [setup guide](IPAD-SETUP.md) walks through signing, setup and the first launch.

[Release route](IPA-ROUTE.md) · [Steam engine log](STEAM-ENGINE-LOOP.md) · [Building from scratch](DE-BOOTSTRAP-20260919.md) · [Engineering history](ENGINEERING-HISTORY.md)

`scripts/agepad-ipad.sh check` lists what's ready and what's missing; `setup` builds,
signs and installs in place and copies the game files over USB-C; `sync` copies only
what a game update changed; `kit` makes the release base app and audits it.
Contributions are welcome through issues and pull requests; please keep game and
Steam files out of them.

Before committing, run the same checks as the repository workflow:

```sh
python3 scripts/check-repo-safety.py
python3 -m unittest tests/test_repo_safety.py tests/test_intake.py tests/test_gates.py
scripts/run-de-tests.sh
```
