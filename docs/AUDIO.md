# Audio

The firmware decodes songs itself. DMA moves the samples to I2S, the volume comes from the WM8975 codec (or
`--volume 0-100`), and the clicker's piezo speaker is a square wave. MP3 and WAV play; AAC is still silent.

Workarounds, both tied to iPod software 1.3.1, are in `import/fixes.py`: the song sample count runs about 10x fast
(root cause unknown), and the two cores' busy-waits are cut short so playback is fast enough.

Add songs with `python3 sync_songs.py FOLDER` (NanoCore closed). See CHANGELOG.md.

## Open: AAC is silent (investigation notes, 20 s test file, `add_songs.py --keep`)
"Now Playing" stays at 0:00 and nothing reaches the DMA. What happens, in order:
1. The CPU audio thread submits a job through `0x18A0F0` and sets the busy flag at `0x147EC5F4`. The first two
   jobs finish (flag cleared at `0x5561C` from another thread); the third never does.
2. About 76 ms later the same thread takes the two-core lock at `0x1489ED1C` (acquire `0x1DBA40`, release
   `0x1DB9D4`) and calls `0x18A0F0` again, which waits in `0x47368` for the busy flag (2000 ms timeout per wait).
3. The COP asks for that lock and spins at `0x1DBB04`. The CPU goes idle.

So the question is why the third job never completes. Next: follow the thread that clears the flag
(call path `0x8F984 > 0x14DFE4 > 0x4A58C > 0x1BE37C > 0x45920 > 0x5561C`) and see where it stops after job 3.
The lock itself works: it was seen being released and handed over many times before the hang.
These addresses are from one test run; heap addresses may differ with other files.

(last tested v3.1.0)
