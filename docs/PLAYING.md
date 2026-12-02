# Playing AgePad

![A skirmish on an iPad Pro](images/ipad-skirmish-20260926.jpg)

**Need help or found a bug?** Ask in the [Discord](https://discord.gg/xwHfUD2bxW) or
[open an issue](https://github.com/chrissotraidis/agepad/issues). `scripts/agepad-ipad.sh logs` copies the iPad's logs to
your Mac (it needs Xcode and `brew install libimobiledevice`; set `AGEPAD_BUNDLE_ID` if
your app ID isn't the default); please don't attach game files, saves or Steam details.

[Frequently asked questions](../README.md#frequently-asked-questions) · [Setup guide and full controls](IPAD-SETUP.md) · [Release route and limits](IPA-ROUTE.md)

- **Touch:** tap to select, two-finger tap for orders (right click), two- or
  three-finger drag to move the map, pinch to zoom. Side buttons: R-CLICK, IDLE villager, TOWN
  center, ZOOM and MENU.
- **Apple Pencil:** tap a unit, then each Pencil tap on the map is an order; hold for
  half a second, double-tap the Pencil, or squeeze an Apple Pencil Pro to stop.
- **Mouse, trackpad and keyboard:** clicks, right clicks, drag-select, the wheel
  (zoom) and the game's own hotkeys.
- **Online and offline:** AgePad connects through its in-app Steam engine; full
  online matches are not yet verified.
  Without Internet AgePad uses Steam's offline mode (single player, skirmish and
  campaigns). Open AgePad once with Internet before you go offline.
- **HUD size** starts at 125% on a new install; change it in the game's
  Options → Interface. **Signing out:** iPad Settings → AgePad → *Sign out of Steam*.

Checked on the tested iPad: touch, Apple Pencil, keyboard and trackpad, save/load,
Steam sign-in, going online, and offline play. Map dragging was rebuilt on 30
September: the map now follows your fingers (a little faster than them, 1.2×;
before, it moved the wrong way, ignored small drags and ran away on big ones),
iPadOS no longer takes three-finger swipes for undo, and a drag no longer turns into
a zoom halfway. A mouse, full online matches, sessions over an hour and other iPad
models are not yet verified.
