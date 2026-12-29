# NanoCore Architecture

Low-level emulator for the 1st-gen iPod nano running Apple's stock firmware (OS, UI, audio playback, Diagnostics) via Unicorn.

```mermaid
flowchart LR
    ROM[Boot ROM / firmware] --> CORES
    subgraph CORES[Two ARM7TDMI cores - Unicorn]
        CPU
        COP
    end
    CORES <--> MEM[Shared SDRAM, IRAM, flash]
    CORES <-->|MMIO| DEV[PP502x peripherals]
    DEV --> LCD[LCD]
    DEV <--> ATA[ATA storage: storage.img]
    DEV <--> WHEEL[Click wheel]
    DEV --> AUDIO[I2S + WM8975 codec, piezo]
    LCD --> HOST[Host: pygame window / speakers / WAV]
    WHEEL <--> HOST
    AUDIO --> HOST
```

## Runtime Model

- **Dual cores (sequential, shared memory):** One Unicorn instance each for PortalPlayer `CPU` and `COP`, both mapped to the same host buffers. They take turns in slices of up to `20,000` instructions; sleeping cores are skipped until woken.
- **Timing (not cycle-accurate):** Derived from instruction count at `75` instructions/$\mu\text{s}$. Rate scales down during audio playback to cut host CPU load. When both cores sleep, the clock fast-forwards to the next interrupt.
- **Boot modes:**
  - `--boot rom` *(default)*: Starts CPU at `0x0`; flash is mapped at `0x0` until the firmware remaps the memory controller to swap in SDRAM.
  - `--boot direct`: Skips the ROM *(needs polishing)*.
- **MMIO:** Hardware register accesses route to Python device models; unmodeled registers behave as plain storage.
- **Interrupts:** Checked between slices. Pending IRQs/FIQs dispatch through a small ARM instruction trampoline so processor mode and banked registers switch properly.
- **Audio pipeline:**
  1. Emulated cores decode audio in firmware.
  2. DMA pushes decoded samples to I2S.
  3. Firmware configures volume/sample rate on WM8975 over I2C.
  4. Host scales volume and outputs to speakers, WAV, or both.
  - Clicker piezo is emulated separately as a square wave.
- **Display & input:** Firmware writes to the emulated LCD rendered via `pygame`; keyboard/mouse map to click wheel touches and buttons.

## Module Map

| File | Responsibility |
|---|---|
| `main.py` | CLI flags, setup, main loop |
| `sync_songs.py` | Manual song syncing |
| `import/machine.py` | CPU/COP instances, memory map, IRQs/FIQs, scheduler, boot |
| `import/devices.py` | PP502x peripherals (timers, interrupts, DMA, core control) |
| `import/ata.py` | ATA storage backed by `storage.img` |
| `import/disk.py` | Disk image generator |
| `import/lcd.py` | LCD controller |
| `import/wheel.py` | Click wheel and buttons |
| `import/i2c.py` | I2C bus |
| `import/codec.py` | WM8975 audio codec |
| `import/audio.py` | I2S audio output |
| `import/audio_out.py` | Host audio / WAV output & pacing |
| `import/fixes.py` | Firmware-specific patches/workarounds |
| `import/ui.py` | `pygame` iPod window |
| `import/tracer.py` | Hardware logging (`--trace`) |
| `import/hang.py` | Hang/stuck-firmware detector |

## Firmware Hooks (OSOS Stubs)

Hardcoded addresses tied to one specific Apple firmware build.

| Address | Location | Effect | Guarded? |
|---|---|---|---|
| `0x1714D4` | `main.py` | Handles wait after LCD DMA transfer | No |
| `0x19E184` | `import/fixes.py` | Fixes song sample count (otherwise runs ~10× fast) | Yes (instruction check) |
| `0x4001D88C` | `import/fixes.py` | Yields core slice early while spinning on a lock | Yes (instruction check) |
| `0x18E60C` | `import/fixes.py` | Yields core slice early while waiting for work | Yes (instruction check) |

> **Experimenting tips:** Use `--trace` (`import/tracer.py`) to inspect MMIO traffic and `import/hang.py` to catch stalls. If testing a different firmware version, expect the guarded hooks in `import/fixes.py` to silently no-op and `0x1714D4` in `main.py` to need updating.
