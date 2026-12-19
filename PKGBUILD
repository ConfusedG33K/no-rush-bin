# Maintainer: Rajiv <rajiv@localhost>
pkgname=no-rush-bin
pkgver=0.17.0
pkgrel=1
pkgdesc="No Rush desktop app (repackaged from official AppImage using system GTK3/WebKitGTK/GStreamer)"
arch=('x86_64')
url="https://no-rush.app"
license=('LicenseRef-proprietary')
depends=(
    'cairo'
    'dbus'
    'gdk-pixbuf2'
    'glib2'
    'glibc'
    'gst-plugin-pipewire'
    'gst-plugins-base'
    'gst-plugins-good'
    'gstreamer'
    'gtk3'
    'hicolor-icon-theme'
    'libsoup3'
    'sh'
    'webkit2gtk-4.1'
)
optdepends=(
    'libayatana-appindicator: system tray icon support'
    'libappindicator: system tray icon support (alternative)'
)
provides=('no-rush')
conflicts=('no-rush')
options=('!strip' '!debug')
noextract=("${pkgname}-${pkgver}.AppImage")
source=(
    "${pkgname}-${pkgver}.AppImage::https://github.com/amone-labs/no-rush/releases/download/v${pkgver}/no-rush_amd64.AppImage"
    'no-rush.sh'
    'no-rush.desktop'
)
sha256sums=(
    'c0ce9263b9e63a6a2ffd4ed9f2ae2e44b8a9901b480811f2925c5a6444e3b797'
    '5c41fb422602d9b04e4e748f63698a14277a3496d7b760d6967fc4dc35138392'
    '68e4134b886b0f1e28ef7791e001ad079a09059c9649de246c1523175871b8fa'
)

prepare() {
    cd "${srcdir}"
    rm -rf squashfs-root
    chmod +x "${pkgname}-${pkgver}.AppImage"
    ./"${pkgname}-${pkgver}.AppImage" --appimage-extract >/dev/null
}

package() {
    cd "${srcdir}/squashfs-root"

    # Install only the Tauri binary (no bundled Ubuntu libs) so it links cleanly
    # against system GTK3, WebKitGTK 4.1, and GStreamer.
    if [[ -f usr/bin/no-rush ]]; then
        install -Dm755 usr/bin/no-rush "${pkgdir}/usr/lib/no-rush/no-rush"
    else
        install -Dm755 usr/bin/app "${pkgdir}/usr/lib/no-rush/no-rush"
    fi

    # Launcher wrapper (PipeWire sink rank + COSMIC Wayland XWayland fallback)
    install -Dm755 "${srcdir}/no-rush.sh" "${pkgdir}/usr/bin/no-rush"

    # Desktop entry
    install -Dm644 "${srcdir}/no-rush.desktop" "${pkgdir}/usr/share/applications/no-rush.desktop"

    # Icons
    for size in 32x32 128x128 256x256@2; do
        if [[ -f "usr/share/icons/hicolor/${size}/apps/no-rush.png" ]]; then
            install -Dm644 "usr/share/icons/hicolor/${size}/apps/no-rush.png" \
                "${pkgdir}/usr/share/icons/hicolor/${size}/apps/no-rush.png"
        elif [[ -f "usr/share/icons/hicolor/${size}/apps/app.png" ]]; then
            install -Dm644 "usr/share/icons/hicolor/${size}/apps/app.png" \
                "${pkgdir}/usr/share/icons/hicolor/${size}/apps/no-rush.png"
        fi
    done
}
