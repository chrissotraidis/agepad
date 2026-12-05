# AgePad

<p align="center">
  <img src="assets/agepad-icon-1024.png" width="128" height="128" alt="AgePad app icon">
</p>

<p align="center">
  <img alt="iPad with 8 GB or more" src="https://img.shields.io/badge/iPadOS-8%20GB%2B%20iPad-0A84FF?logo=apple">
  <img alt="Metal renderer" src="https://img.shields.io/badge/renderer-Metal-5E5CE6">
  <img alt="Native Mac game code" src="https://img.shields.io/badge/game%20code-native%20Mac%20arm64-FF9F0A">
  <img alt="Developer preview" src="https://img.shields.io/badge/status-developer%20preview-FFD60A">
  <img alt="Game data not included" src="https://img.shields.io/badge/game%20data-not%20included-FF453A">
  <a href="https://github.com/chrissotraidis/padmint"><img alt="Build AgePad with PadMint" src="https://img.shields.io/badge/PadMint-build%20your%20own-3EB489"></a>
  <a href="https://discord.gg/xwHfUD2bxW"><img alt="Join the AgePad Discord" src="https://img.shields.io/badge/Discord-Join%20the%20community-5865F2?logo=discord&amp;logoColor=white"></a>
</p>

**Age of Empires II: Definitive Edition on iPad, running your own Steam copy of the Mac game natively.**
AgePad brings touch, Apple Pencil, mouse and keyboard controls and an in-app Steam
sign-in to the iPad. There is no streaming and no computer at play time, online
or offline.

AgePad runs the Mac edition of Age of Empires II: Definitive Edition (developed by
Forgotten Empires and World's Edge, published by Xbox Game Studios, Mac port by
Feral Interactive) on iPadOS. The Mac game is already native Apple silicon code, so
it runs directly on the iPad with no emulation or translation. AgePad supplies the
Mac system pieces the iPad lacks, a little like Wine does for Windows programs:
iPad windows and input in place of AppKit, iPad answers to Mac-only graphics and
sound calls, and Valve's own Steam client engine from your Mac's Steam running
inside the app. See [how it works](docs/HOW-IT-WORKS.md).

> [!CAUTION]
> **Steam compatibility and account safety are unconfirmed.** AgePad modifies
> local copies of Steam client and SDK files to run on iPadOS and uses internal
> client interfaces. We cannot confirm whether this integration complies with
> Steam's terms or what consequences using it could have for your account,
> including restrictions or bans. I am investigating interoperability changes
> with the goal of making the port compliant; that outcome is not established or
> guaranteed. Consider this uncertainty before signing in. For comparable
> projects and reported bans, see [Steam account safety](docs/STEAM-ACCOUNT-SAFETY.md)
> and the [full risk review](docs/STEAM-ACCOUNT-RISK.md).

> [!IMPORTANT]
> **Bring your own game.** AgePad needs Age of Empires II: Definitive Edition from
> Steam (the Mac version comes with the Steam purchase). Releases contain only
> AgePad's own code: no game program, game data, Steam software or saves. You
> assemble your app on your Mac from your own copy.

> [!NOTE]
> **AI disclosure:** AgePad uses substantial AI assistance for code, tests,
> documentation, debugging and maintenance. There is no audited percentage of
> AI-generated code. Build, test and device records describe what was checked.

## Get AgePad

The [AgePad 0.1.3 preview](https://github.com/chrissotraidis/agepad/releases/latest)
app, `AgePad-v0.1.3-ios-unsigned.ipa`, is about 1 MB because it holds only
AgePad's own code. Your Mac adds your own game files to it in a few seconds,
along with Steam for Mac's libraries downloaded from Valve, and you install the
result with your usual sideloading tool.
[How the release works](docs/IPA-ROUTE.md).

**You need** an Apple silicon Mac with Age of Empires II: DE installed through Steam,
an iPad with 8 GB of memory or more and 25 GB free, and a sideloading tool. A paid
Apple Developer account is recommended for full matches
([why](docs/IPA-ROUTE.md#memory-the-one-real-limit)). Without a Mac, see
[PadMint's Windows list](https://github.com/chrissotraidis/padmint/blob/main/docs/WINDOWS.md),
which records the Windows route being explored.

**Version check:** AgePad 0.1.3 needs the exact game version its base app was made
for (game version 493785.110040, Steam build 26272505, from 29 November 2026). Steam
for Mac's own libraries no longer need to match: the build downloads the pinned ones
from Valve. If Steam updates the game again and you get a version mismatch, stop
there and wait for the matching AgePad release. Don't change the recipe's hashes to
force it through.

### With PadMint

AgePad is in PadMint 0.2.7 and newer.

1. Download [PadMint](https://github.com/chrissotraidis/padmint/releases/latest), unzip it and double-click `PadMint.command`.
2. There is no game file to choose. In the PadMint page that opens in your browser, choose **AgePad** and click **Make my copy**. PadMint downloads the AgePad release, finds your game and Steam in Steam's folders on this Mac, checks every file against the release and saves your AgePad IPA in your Downloads folder, usually in under a minute.
3. Continue with [install and copy the game data](#then-install-and-copy-the-game-data).

### Directly, with the inject command

1. Download this repository and `AgePad-v0.1.3-ios-unsigned.ipa` from the release. The next step uses Python 3. If your Mac doesn't have it yet, macOS offers to install it (Command Line Tools) the first time.
2. Run `scripts/agepad-ipad.sh inject ~/Downloads/AgePad-v0.1.3-ios-unsigned.ipa`. It downloads the pinned Steam for Mac libraries from Valve, checks your game version and writes `generated/AgePad-mine.ipa`.

### Then: install and copy the game data

1. Install your IPA with Sideloadly or AltStore (fine for short matches). For full matches with a paid developer account, set up the memory limit once ([Setup guide, Step 1](docs/IPAD-SETUP.md#step-1--signing-with-the-larger-memory-limit-once)) and install with `scripts/sign-agepad-ipa.sh <your IPA> <iPad ID> [your app ID]`.
2. Connect the iPad, open it in **Finder → Files**, and drag the `AgeOfEmpires2Data` folder (Steam → Age of Empires II: DE → Manage → Browse local files) onto **AgePad**. It is about 20 GB, so keep 25 GB free.
3. Open AgePad and sign in to Steam once by scanning the code with the Steam app on your phone. From then on, tap the icon to play.

The IPA you make contains your own copy of the game program and Steam. Keep it to
yourself and never upload it.

**Update in place.** Reinstalling over an existing AgePad keeps your game files,
saves and Steam sign-in. Deleting the app removes all of them, including the 20 GB
of game data.

To build AgePad yourself from this repository instead, follow the
[setup guide](docs/IPAD-SETUP.md). It needs Xcode and an Apple Developer account.

## Current status

AgePad 0.1.3 is a developer preview, tested on one iPad (iPad Pro 12.9-inch, M2,
8 GB). There it reaches the menu in about 30 seconds, plays skirmishes at about
120 fps, saves and loads, goes online through Steam and plays offline through
Steam's offline mode. Touch, Apple Pencil, keyboard and trackpad were checked.
Map dragging was rebuilt on 30 September so the map follows your fingers.

A mouse, full online matches, sessions over an hour and other iPad models are not
yet verified. The main branch has later changes, such as support for showing AgePad
on a TV, that are not in a release yet. See [known limits](docs/IPAD-SETUP.md#known-limits),
[controls and play notes](docs/PLAYING.md) and the [status log](docs/STATUS.md).

## Frequently asked questions

<details>
<summary><strong>Is this emulation?</strong></summary>

No. The Mac game is native Apple silicon code and runs directly on the iPad's
processor. AgePad supplies the Mac system pieces the iPad doesn't have. See
[how it works](docs/HOW-IT-WORKS.md).

</details>

<details>
<summary><strong>Can I download a ready-to-play IPA?</strong></summary>

No. A complete app would contain Microsoft's game program and Valve's Steam software,
which aren't ours to distribute, and iPadOS only runs code signed into the app. The
release is AgePad's own code plus a list of which of your files go where. `inject`
assembles your app from your own copy. The release is audited to contain no game or
Steam files.

</details>

<details>
<summary><strong>Which iPads work?</strong></summary>

iPads with 8 GB of memory or more, for example iPad Pro with M1, M2 or M4, or iPad
Air with M2 or later. Only an iPad Pro 12.9-inch (M2) has been tested. iPhones and
4–6 GB iPads can't hold a match.

</details>

<details>
<summary><strong>Do I need a paid Apple Developer account?</strong></summary>

It's recommended. With a paid account (99 USD a year) the app gets Apple's larger
memory limit (8 GB on the tested iPad) and lasts a year between installs. A free
Apple ID gives about 5 GB. A five-player match loads and plays, but with little spare
memory, so iPadOS may close long matches. Free installs also expire after 7 days.
See [memory](docs/IPA-ROUTE.md#memory-the-one-real-limit).

</details>

<details>
<summary><strong>Could using AgePad get my Steam account banned?</strong></summary>

We cannot guarantee that it won't. AgePad modifies copies of your Mac Steam client
and SDK files and uses internal client interfaces. We found no substantiated
matching ban precedent, but cannot confirm compliance or calculate a reliable
percentage. [Steam account safety](docs/STEAM-ACCOUNT-SAFETY.md) explains the
comparable projects and documented restrictions, with links to the full research.

VAC bans, publisher game bans and Steam-wide account restrictions are different
outcomes. Genuine login and ownership checks do not establish permission, and
offline mode does not remove the modified files or earlier sign-in. If you cannot
accept this uncertainty, use the supported Mac version.

</details>

<details>
<summary><strong>How does Steam work on the iPad? Is my password stored?</strong></summary>

AgePad runs Valve's own Steam client engine, taken from your Mac's Steam, inside the
app. You sign in once by scanning a QR code with the Steam phone app (or with your
password and Steam Guard). AgePad keeps Steam's sign-in token in the iPad Keychain
and never stores or logs your password. Steam itself decides whether your account
owns the game. The iPad appears in your account as "AgePad (iPad)". To sign out,
open iPad Settings → AgePad → *Sign out of Steam*.

</details>

<details>
<summary><strong>How do the controls work?</strong></summary>

Tap to select, two-finger tap for orders (right click), two- or three-finger drag to
move the map and pinch to zoom. Side buttons give R-CLICK, IDLE villager, TOWN center,
ZOOM and MENU. With an Apple Pencil, tap a unit, then each Pencil tap on the map is
an order. A mouse, trackpad and keyboard give clicks, right clicks, drag-select, wheel
zoom and the game's own hotkeys. The HUD starts at 125% on a new install. Change it
in the game's Options → Interface. See [controls and play notes](docs/PLAYING.md).

</details>

<details>
<summary><strong>Can I play offline, for example on a flight?</strong></summary>

Yes, through Steam's own offline mode: single player, skirmish and campaigns. It
needs an earlier online sign-in on the iPad, so open AgePad once with Internet before
you go. It was tested with Internet blocked. A real airplane-mode flight hasn't been
tried.

</details>

<details>
<summary><strong>What happens when the game or Steam updates?</strong></summary>

The iPad keeps the game version it has and tells you when Steam has a newer one.
Online matches need the current version, which needs a matching AgePad release first.
Each release matches one game and one Steam version, so `inject` refuses newer files
until a matching release is out (building it yourself picks up the new Steam at once).
AgePad attempts Steam's offline mode for connection or protocol failures when cached
ownership permits it. Continued access after token revocation, account restrictions
or future service changes is not guaranteed. See the
[account-risk review](docs/STEAM-ACCOUNT-RISK.md).

</details>

<details>
<summary><strong>How much storage does AgePad use?</strong></summary>

About 20 GB of game data plus about 180 MB for the app. Keep 25 GB free for the
first copy.

</details>

<details>
<summary><strong>Does this repository include Age of Empires II?</strong></summary>

No. There is no game program, game data, Steam software or saves here. Don't request
or attach game files in issues.

</details>

## Report a problem

[Open an issue](https://github.com/chrissotraidis/agepad/issues/new/choose) with your
AgePad version, iPad model and iPadOS version, how the app is signed, and the steps
that led to the problem. `scripts/agepad-ipad.sh logs` copies the iPad's logs to
your Mac. It needs Xcode and `brew install libimobiledevice`, and
`AGEPAD_BUNDLE_ID` if your app ID isn't the default.

Reports are public. Never attach game files, saves, `AgePad-mine.ipa`, Steam login
details, your Steam ID or signing material.

## Build and contribute

`scripts/agepad-ipad.sh check` lists what's ready and what's missing, and `setup`
builds, signs and installs AgePad in place from your own Steam copy. Contributions
are welcome through issues and pull requests. Please keep game and Steam files out
of them.

[Build instructions](docs/BUILDING.md) · [Setup guide](docs/IPAD-SETUP.md) ·
[Release route](docs/IPA-ROUTE.md) · [Contribution guidelines](CONTRIBUTING.md) ·
[Steam engine log](docs/STEAM-ENGINE-LOOP.md) · [Engineering history](docs/ENGINEERING-HISTORY.md)

## Community and support

[Join the Discord](https://discord.gg/xwHfUD2bxW) for help and news. It is one
community for AgePad and its sibling projects, such as KartPad, BlueWake and
MeleePad. Ask about setup, building with PadMint and installing, share how it runs
on your device, and hear about new releases first.

Found a bug? [Open an issue](https://github.com/chrissotraidis/agepad/issues)
with your device, its OS version and the steps that led to it.

## License

AgePad's own code is released under the [MIT License](LICENSE). Game and Steam files
are not included in this repository and are not covered by it. Third-party code and
patches keep their own licenses: [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md).

## Legal

Age of Empires II: Definitive Edition is developed by Forgotten Empires and World's
Edge and published by Xbox Game Studios. The Mac version is by Feral Interactive.
Steam is Valve's. AgePad is an independent fan project and is not affiliated with or
endorsed by any of them, or by Apple.
