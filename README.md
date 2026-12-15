# Nord Lead 2 VA — Polyphonic C++ VST3 Synthesizer

A 16-voice polyphonic C++20 / JUCE 8 VST3 & Standalone virtual-analog synthesizer replicating the specifications, DSP character, `.syx` patch format, and iconic front panel of the **Clavia Nord Lead 2**.

## Specifications & Features

- **Oscillators (`Source/DSP/OscillatorSection.h`)**: Dual anti-aliased oscillators — Osc 1 (`Sine`, PolyBLAMP `Triangle`, PolyBLEP `Sawtooth`, DC-compensated `Pulse` with PWM) & Osc 2 (`Triangle`, `Sawtooth`, `Pulse`, `Noise`) — plus Through-Zero **Linear FM**, Sub-Sample **Hard Sync**, and 4-quadrant **Ring Modulation**.
- **Multimode Filter (`Source/DSP/MultimodeFilter.h`)**: ZDF/TPT State-Variable Filter (`LP 12`, `HP 12`, `BP 12`, `Notch`), 4-pole nonlinear TPT Ladder (`LP 24`), resonance, velocity sensitivity, 4-step KBD Track, Filter ADSR, and characteristic Nord asymmetric distortion (`DIST`).
- **Modulation, Arpeggiator & Performance (`Source/DSP/LFO.h`, `NordArpeggiator.h`, `Envelopes.h`, `NordSynthEngine.h`)**: 2 host-tempo syncable / free-running LFOs (`LFO 1` & `LFO 2 / ARPEGGIATOR` with `Up`/`Down`/`Up-Down`/`Random` 1–4 octave Arpeggiator), AD Modulation Envelope, Amp ADSR + Patch Gain, 16-voice polyphony with voice stealing, Poly/Legato/Mono, Portamento, Stereo Unison, **Velocity/Morph (`ASSIGN`)**, **Middle-C `KB SPLIT`**, and **8-zone analog `PERC MODE`** (10 built-in factory presets).
- **Clavia Nord Lead 2 `.syx` / `.mid` SysEx Support (`Source/NordSysEx.h`)**:
  - Click the orange-red **`SYX`** button in the `PROGRAM` block or **Drag & Drop** any Nord Lead 2 / 2X `.syx` (single 139/149-byte patch or full 99-patch bank) or `.mid` SysEx file directly onto the plugin window.
  - **Shift + Click `SYX`** to export the current patch as a standard 149-byte Nord Lead 2X `.syx` file (including 1:1 `Sine`, `Ring Mod`, `Sync`, `Distortion`, `Arpeggiator`, `Morph`, and `Amp Gain` encoding).
  - Also accepts live Nord Lead 2 SysEx dumps directly on the MIDI input.
- **1:1 Hardware-Faithful Interface (`Source/UI/`)**: All-red folded steel chassis with rear jack collars, deep navy overlay with bottom-left diagonal red wedge, far-left `MASTER LEVEL` + `Velocity/Morph` (`ASSIGN`, `SPLIT`, `PERC`), steel-grey/mustard-yellow modules, red-skirted fluted knobs, emerald-green LEDs, slanted red 7-segment `PROGRAM` display, interactive cedar **Wooden Pitch Stick**, brushed-silver **Stone Mod Wheel**, and 49-key playable keybed.

## Building & Installing on Windows 10 / 11 (x64)

### Option A: One-Click Local Script (`build_windows.bat`)
1. Install [Git](https://git-scm.com/download/win), [CMake 3.22+](https://cmake.org/download/), and **Visual Studio 2022 Community** (*Desktop development with C++*).
2. Double-click **`build_windows.bat`** (run as Administrator to auto-install into `C:\Program Files\Common Files\VST3\`).
3. Re-scan VST3 plugins in your DAW (FL Studio, Ableton Live, Cubase, Reaper, Studio One, etc.).

### Option B: Manual Windows PowerShell Commands
```powershell
cmake -B build -G "Visual Studio 17 2022" -A x64
cmake --build build --config Release --parallel
ctest --test-dir build -C Release --output-on-failure
```
Copy `build\NordLead2VST3_artefacts\Release\VST3\Nord Lead 2 VA.vst3` to `C:\Program Files\Common Files\VST3\`.

### Option C: Automatic Cloud Build (GitHub Actions)
Push this repository to GitHub — `.github/workflows/build.yml` automatically compiles and publishes downloadable `NordLead2VA-Windows-10-x64`, `NordLead2VA-macOS-Universal`, and `NordLead2VA-Linux-x64` VST3 & Standalone artifacts.

## Building on Linux / macOS
```bash
cmake -B build -DCMAKE_BUILD_TYPE=Release
cmake --build build --config Release --parallel
ctest --test-dir build --output-on-failure
```
