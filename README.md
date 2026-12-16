# no-rush-bin (Arch Linux / CachyOS PKGBUILD)

Repackages the official [No Rush](https://no-rush.app) Linux AppImage cleanly for Arch Linux and Arch-based distros (such as CachyOS):

- **System libraries instead of bundled Ubuntu 22.04 libs:** installs only the Tauri binary (`/usr/lib/no-rush/no-rush`) so it links cleanly against system `gtk3`, `webkit2gtk-4.1`, `libsoup3`, and `gstreamer` (fixing `WebKitNetworkProcess` crashes, GStreamer plugin lookup, and GTK3/Wayland input errors).
- **Reliable track switching on PipeWire:** prefers `pipewiresink` (`gst-plugin-pipewire`) over `pulsesink` (`pipewire-pulse`), avoiding audio stream stalls when switching between tracks.
- **COSMIC DE resize/maximize fix:** defaults to `GDK_BACKEND=x11` on COSMIC sessions (while respecting explicit user `GDK_BACKEND` overrides and leaving other desktops untouched).
- **Single-instance launcher behavior:** when launched again while hidden in the system tray, activates the existing tray menu's `"Open No Rush"` item over D-Bus instead of spawning a duplicate process.
## Install / Update

```bash
git clone [https://github.com/ConfusedG33K/no-rush-bin.git](https://github.com/ConfusedG33K/no-rush-bin.git)
cd no-rush-bin
makepkg -si
