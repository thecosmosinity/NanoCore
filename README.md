# NanoCore
(formerly, bigPod)

<img width="128" height="128" alt="nanocore logo" src="https://github.com/user-attachments/assets/d9d94e9c-edd1-4ae3-8fc3-69f887c81023" />

The **ONLY** iPod nano 1st generation (PP5022C) emulator in Python, built mostly by vibing with Claude Sonnet, somehow still booting real firmware.

**Current release:** `v3.1.1` | **Docs:** [here!](https://github.com/thecosmosinity/NanoCore/wiki)

---

## Preview

<p align="center">
  <img width="210" alt="iPod playing music" src="https://github.com/user-attachments/assets/23628b0a-ed76-429d-b9ce-37f0268fb8fc" />
  <img width="210" alt="iPod in diagnostic mode" src="https://github.com/user-attachments/assets/47767362-60a2-41c2-8b54-9f59921adb4d" />
  <img width="210" alt="About menu" src="https://github.com/user-attachments/assets/5376157a-20fe-459f-9e9e-27869acc36e5" />
  <img width="210" alt="Main menu" src="https://github.com/user-attachments/assets/760a9ef2-3a45-4201-9cb8-2f3f97809e2d" />
</p>

---

## Quick Start

Drop your firmware dumps into `firmware/` (`osos.fw`, `rom.bin`, `rsrc.fw` as needed), then run:

```bash
python3 main.py
```

Check the [wiki](../../wiki) for `--volume`, `--boot-keys`, `--usb`, `--headless`, and every other flag.

---
## System Requirements
### Required
Anything that runs python!

### Recommended
- As NanoCore's emulation depends purely on your CPU performance, these CPU's (mobile) are what ran it without any slowdowns or hiccups

- i7-8665u
- i5-8th gen
- i5-1135G7


---
## Status

### Works
- Boots retail OSOS and cloned iPod disk images
- Diagnostics mode (most tests; see the wiki for caveats)
- Force rebooting (`Select + Menu` hold, plus reboot delay/hold tuning)
- Audio output (clicker and songs, though still a bit choppy)
- REAL Hardware acceleration (a big step up from earlier builds)

### Doesn't / Rough Edges
- Only retailOS boots right now
- Rockbox support is pending...

---

## Roadmap (v3.x)

1. Smooth out choppy audio playback
2. iPodloader2 booting
3. Rockbox booting

---

## Why NanoCore?

- Actually has a UI, click-wheel controls, audio, and a CLI wiki instead of just raw register dumps
- Supports real audio output (including WAV capture) and configurable volume (`--volume`)
- Actively iterated on with tagged releases
- Quite frankly, the ONLY iPod nano 1st generation emulator
- Every switch and patch is documented throughly

---

## AI / Vibe-Coding Disclosure

Most of this repo was generated and iterated on with **Claude Sonnet**, including a lot of the heavy lifting around PortalPlayer firmware/MMIO stubs, getting retailOS past boot loops, and audio patches. Expect rough edges and weird hacks in the diffs.
