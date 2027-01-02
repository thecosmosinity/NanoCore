# [NanoCore](https://thecosmosinity.github.io/NanoCore/)
(formerly, bigPod)

<img width="128" height="128" alt="nanocore logo" src="https://github.com/user-attachments/assets/d9d94e9c-edd1-4ae3-8fc3-69f887c81023" />

The **ONLY** iPod nano 1st generation (PP5022C) emulator in Python, built mostly by vibing with Claude Sonnet, somehow still booting real firmware.

**Current release:** `v5.0.0` | **Docs:** [here!](https://github.com/thecosmosinity/NanoCore/wiki)

---

## Preview

<img height="450" alt="image" src="https://github.com/user-attachments/assets/97c1f584-6c68-412c-9048-2f721977b743" />
<img height="450" alt="Screenshot 2026-12-30 132059" src="https://github.com/user-attachments/assets/14be9c1e-dd19-4913-a608-5b4b7c09e648" />
<img height="450" alt="Screenshot 2026-12-30 015934" src="https://github.com/user-attachments/assets/694ab998-c130-4c33-985c-f1425091e41a" />
<img height="450" alt="Screenshot 2026-12-30 020444" src="https://github.com/user-attachments/assets/fa12f806-9770-4c8d-b673-212926aaae99" />
<img height="450" alt="Screenshot 2026-12-30 020407" src="https://github.com/user-attachments/assets/d0cb81ff-1fbf-4b54-8229-0f1be6dfddeb" />
<img height="450" alt="Screenshot 2026-12-30 020022" src="https://github.com/user-attachments/assets/5b5590ef-dd05-408c-9fe6-8f98aef80be6" />

---
## Status

### Works
- Boots retailOS, rockbox, and iPodLinux! (experimental (both through ipodloader2) and cloned iPod disk images
- Diagnostics mode (most tests; see the wiki for caveats)
- Force rebooting (`Select + Menu` hold, plus reboot delay/hold tuning)
- Audio output (clicker and songs, though still a bit choppy)
- REAL Hardware acceleration (a big step up from earlier builds)

### Doesn't / Rough Edges

- Podzilla support is planned for v5.1.0
- Heavy testing to make sure everything is as stable as can be

---
## Quick Start

Drop your firmware dumps into `firmware/` (`osos.fw`, `rom.bin`, `rsrc.fw` as needed), then run:

```bash
python3 main.py
```
---

## Why NanoCore?

- Actually has a UI, click-wheel controls, audio, and a CLI wiki instead of just raw register dumps
- Boots the REAL retailOS, Rockbox and iPodLinux that are on REAL iPod Nanos (ipodlinux is a fork called linux4nano, read about it [here!](https://github.com/thecosmosinity/linux4nano)
- Supports real audio output (including WAV capture) and configurable volume (`--volume`)
- Actively iterated on with tagged releases
- Quite frankly, the ONLY iPod nano 1st generation emulator
- Every switch and patch is documented throughly

Check the [wiki](../../wiki) for `--volume`, `--boot-keys`, `--usb`, `--headless`, and every other flag.

---
## System Requirements
### Required
Anything that runs python!

### Recommended
- As NanoCore's emulation depends purely on your CPU performance, these CPU's (mobile) are what ran it without any slowdowns or hiccups
- i7-8665u
- i5-8th gen (any)
- i5-1135G7
- Basically, any post 6th gen intel CPU will run it fine! (i don't use amd so no opinion)

---

## AI / Vibe-Coding Disclosure

Most of this repo was generated and iterated on with **Claude Sonnet**, including a lot of the heavy lifting around PortalPlayer firmware/MMIO stubs, getting retailOS past boot loops, and audio patches. Expect rough edges and weird hacks in the diffs.

---

## Acknowledgements

- A huge Thank You! To the rockbox team for their documentation
- The folks over in the iPoddities and iPod Nano Hacking Discord servers for their feedback
- And of course, Claude :)
