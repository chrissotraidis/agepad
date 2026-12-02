# How AgePad works

AgePad is not an emulator, and no CPU instructions are translated. The Mac edition
of the game is already native Apple silicon code, and an iPad runs the same kind
of processor on a close relative of macOS, so the game's own program runs directly
on the iPad at full speed. What the iPad lacks is the Mac's app frameworks, so
AgePad fills that gap, a little like Wine does for Windows programs:

| Piece | What AgePad does |
| --- | --- |
| The game program | Your own copy, with only its header relabelled from Mac to iPad; code and data are byte-identical |
| Mac windows, mouse and keyboard (AppKit) | Replaced by iPad windows, touch, Apple Pencil, trackpad and keyboard |
| Graphics and sound | Mac-only Metal and CoreGraphics calls answered with their iPad equivalents |
| Steam | Valve's own Steam client engine, from your Mac's Steam, running inside the app |

iPadOS runs only code signed into an app, so each player assembles and signs their
own copy. [The release route](IPA-ROUTE.md) has the details.
