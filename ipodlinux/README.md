# iPodLinux on NanoCore

Needs NanoCore v5.0.0 or newer. Drop this `ipodlinux` folder into the NanoCore folder, then:

```
python main.py                        (once, if you have no storage.img yet; then quit)
python install.py --linux ipodlinux
python main.py --linux
```

Or start it from the loader menu, next to Apple OS and Rockbox: run `python main.py --boot-custom loader.bin`,
choose **iPodLinux** with Play/Pause (`Space`) and press SELECT (`Return`).

You need your `firmware/` files. The installer puts the kernel at `/linux.bin` on the data partition and adds the
root filesystem as a third partition, so `storage.img` grows by 16 MB. Running it again replaces both, including
anything you changed in Linux. Boot takes roughly a minute.

## Using it

The rootfs has no Podzilla, so a small menu (`/bin/gui`) runs instead. Press a button, then SELECT:

| Button | Key | Shows |
| --- | --- | --- |
| MENU | `M` | kernel version and date |
| PLAY | `Space` | processes |
| NEXT | `Right` | files in `/` |
| PREV | `Left` | memory |

If your rootfs has `/bin/podzilla`, remove `/bin/gui` and it will be started instead.
`rawdisk.py` mounts the data partition only, not the ext2 root partition.

`Read-only file system` for `/iPod_Control` during boot is harmless.

## The kernel

The 2004 `uclinux-2.4.24-ipod0` kernel only knows the PP5002 chip (1st to 3rd generation iPods), so it cannot
run on a nano. `linux.bin` is built from [iPodLinux 2.4.32](https://github.com/iPodLinux/linux-2.4.32-ipod),
which supports the nano, with the changes in `nanocore-kernel.patch`:

- build fixes for a modern gcc (including `memset`/`memcpy` returning their pointer, and our own divide routines);
- programs run in 32-bit user mode instead of the 26-bit mode an ARM7 does not have;
- the clock driver converts all the clock chip's BCD fields.

Rebuild it with `build-kernel.sh` (run it from this folder) on Linux. The kernel is GPL; keep the patch and script with the binary.
