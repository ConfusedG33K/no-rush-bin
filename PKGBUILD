# Maintainer: Rajiv <rajiv@localhost>
pkgname=no-rush-bin
pkgver=0.16.9
pkgrel=2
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
    'e07033154c4f9a7d44f2d3e0397ec45236c1d2be9ca34f4e13424e7108679244'
    '8f010036d9e2b29cf1845f59b708f9c89637a97e769de95f7f840bc4a5772dc4'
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
    install -Dm755 usr/bin/app "${pkgdir}/usr/lib/no-rush/no-rush"

    # Launcher wrapper (handles COSMIC Wayland XWayland fallback cleanly)
    install -Dm755 "${srcdir}/no-rush.sh" "${pkgdir}/usr/bin/no-rush"

    # Desktop entry
    install -Dm644 "${srcdir}/no-rush.desktop" "${pkgdir}/usr/share/applications/no-rush.desktop"

    # Icons (renamed from generic app.png to avoid collisions)
    install -Dm644 usr/share/icons/hicolor/32x32/apps/app.png \
        "${pkgdir}/usr/share/icons/hicolor/32x32/apps/no-rush.png"
    install -Dm644 usr/share/icons/hicolor/128x128/apps/app.png \
        "${pkgdir}/usr/share/icons/hicolor/128x128/apps/no-rush.png"
    install -Dm644 usr/share/icons/hicolor/256x256@2/apps/app.png \
        "${pkgdir}/usr/share/icons/hicolor/256x256@2/apps/no-rush.png"
}
