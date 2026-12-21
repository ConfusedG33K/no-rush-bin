# Maintainer: Rajiv <rajiv@localhost>
pkgname=no-rush-bin
pkgver=0.17.1
pkgrel=2
pkgdesc="No Rush desktop app (repackaged from official .deb using system GTK3/WebKitGTK/GStreamer)"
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
source=(
    "${pkgname}-${pkgver}.deb::https://github.com/amone-labs/no-rush/releases/download/v${pkgver}/no-rush_amd64.deb"
    'no-rush.sh'
    'no-rush.desktop'
)
sha256sums=(
    'f0fb62eebf7c9c06d810a39e69561f537f54cdbfbfb2bdd92caff3b0bb998849'
    '5c41fb422602d9b04e4e748f63698a14277a3496d7b760d6967fc4dc35138392'
    '68e4134b886b0f1e28ef7791e001ad079a09059c9649de246c1523175871b8fa'
)

prepare() {
    cd "${srcdir}"
    rm -rf data
    mkdir -p data
    bsdtar -xf data.tar.* -C data
}

package() {
    cd "${srcdir}/data"

    # Install Tauri binary cleanly under /usr/lib/no-rush so /usr/bin/no-rush can wrap env defaults
    install -Dm755 usr/bin/no-rush "${pkgdir}/usr/lib/no-rush/no-rush"

    # Launcher wrapper (PipeWire sink rank + COSMIC Wayland XWayland fallback)
    install -Dm755 "${srcdir}/no-rush.sh" "${pkgdir}/usr/bin/no-rush"

    # Desktop entry
    install -Dm644 "${srcdir}/no-rush.desktop" "${pkgdir}/usr/share/applications/no-rush.desktop"

    # Icons
    for size in 32x32 128x128 256x256@2; do
        install -Dm644 "usr/share/icons/hicolor/${size}/apps/no-rush.png" \
            "${pkgdir}/usr/share/icons/hicolor/${size}/apps/no-rush.png"
    done
}
