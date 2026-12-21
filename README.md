# no-rush-bin (Arch Linux / CachyOS PKGBUILD)

Repackages the official [No Rush](https://no-rush.app) Linux `.deb` cleanly for Arch Linux and Arch-based distros (such as CachyOS):

- **Native system libraries:** installs the upstream binary cleanly without bundled Ubuntu libraries, linking directly against system `gtk3`, `webkit2gtk-4.1`, `libsoup3`, and `gstreamer`.
- **Reliable track switching on PipeWire:** prefers `pipewiresink` (`gst-plugin-pipewire`) over `pulsesink` (`pipewire-pulse`), avoiding audio stream stalls when switching between tracks.
- **COSMIC DE resize/maximize fix:** defaults to `GDK_BACKEND=x11` on COSMIC sessions (while respecting explicit user `GDK_BACKEND` overrides and leaving other desktops untouched).

## Install / Update

```bash
git clone https://github.com/ConfusedG33K/no-rush-bin.git
cd no-rush-bin
makepkg -si
```

To update later:

```bash
git pull
makepkg -si
```
