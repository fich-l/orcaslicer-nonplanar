OrcaSlicer Nonplanar v0.2: now based on **OrcaSlicer 2.5.3** (was 2.4.2), for macOS (Apple Silicon), Windows (x64) and Linux (x86_64).

**Changes**
- Based on OrcaSlicer 2.5.3 with all its new features and fixes.
- Fixed: slicing stopped with "an internal check failed (path … was not projected onto its surface)" on flat
  models whose sloped top comes within a few tenths of a millimetre of the bed (#9). Shells that would lie below
  the first layer are no longer created there; the planar layers print that part.
- Faster slicing: the surface projection is computed once per surface, and the print-order planning runs in
  parallel (thanks to [SFRSKZ](https://github.com/SFRSKZ), #4). Large models slice several times faster; the
  G-code is unchanged.

**Note:** very flat, large parts may need a lower "Maximum nonplanar angle" (for example 8°) when the slicer
reports that no print order avoids a hotend collision.

**Install**
- **Windows:** run the `-Setup.exe` installer or unzip the portable ZIP. The app is unsigned: click "More info", then "Run anyway".
- **Linux:** `chmod +x` the AppImage and start it.
- **macOS:** open the DMG and drag the app to Applications. The app is unsigned: on macOS 15 and newer, start it once,
  then click "Open Anyway" in System Settings > Privacy & Security (older macOS: right-click > Open).

The app keeps its own settings folder, as in v0.1; an installed OrcaSlicer stays untouched.

**Known limits:** no Intel Macs and no ARM builds for Windows or Linux; Windows and Linux only tested automatically so far; one hotend model for all printers, unsigned, test status.
