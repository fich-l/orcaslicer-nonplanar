# Building OrcaSlicer Nonplanar v0.2

The source is upstream OrcaSlicer **v2.5.3** (commit `40c05129f566f3aef354ef4f9a6b3761fc678365`) plus
`orca-nonplanar.patch` from this repository.

## macOS (Apple Silicon)

Requirements: Xcode (full app, not only the command line tools), CMake, Git. Use a build path **without spaces**.

```bash
git clone https://github.com/OrcaSlicer/OrcaSlicer.git orcaslicer-nonplanar
cd orcaslicer-nonplanar
git checkout 40c05129f566f3aef354ef4f9a6b3761fc678365
git apply /path/to/orca-nonplanar.patch
```

Dependencies (once, takes a while):

```bash
DEVELOPER_DIR=/Applications/Xcode.app/Contents/Developer ./build_release_macos.sh -d -a arm64
```

If the MPFR dependency stops because `makeinfo` is missing, touch its documentation files
(`doc/*.texi`, `doc/stamp-vti`, `doc/version.texi`, `doc/*.info` in the MPFR source folder) and run the command
again.

Then build the app (`-i` keeps XQuartz out, see below):

```bash
DEVELOPER_DIR=/Applications/Xcode.app/Contents/Developer ./build_release_macos.sh -s -a arm64 -i /opt/X11 -i /usr/X11R6
```

The app is at `build/arm64/OrcaSlicer/OrcaSlicer.app`.

**If XQuartz is installed:** CMake then links its OpenGL (`/opt/X11/lib/libGL.1.dylib`), and the app only starts on Macs
with XQuartz. Keep it out of the wxWidgets dependency and the app by configuring both with
`-i /opt/X11 -i /usr/X11R6` as above. Check the result with `otool -L`: only system libraries may be listed with an absolute path.

## Tests

The nonplanar C++ tests are in `tests/fff_print/test_nonplanar.cpp` (tag `[Nonplanar]`). Build the
`fff_print_tests` target, ad-hoc sign the test bundle (`codesign --force -s - fff_print_tests.app`) and run it
with `NONPLANAR_FIXTURES_DIR` and `NONPLANAR_ORCA_PROFILES_DIR` pointing to the test fixtures and A1 mini
profiles.

## Diagnostics (environment variables)

- `NONPLANAR_PLAN_VERIFY=1`: checks the planner's cached dependencies against a fresh computation (slow).
- `NONPLANAR_DEPOSITION_ORDER=0`: disables the print-order planning (comparison only; the G-code is not
  collision-checked).
