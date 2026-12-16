#!/bin/sh
# 1. Single-instance activation: No Rush hides to the system tray on close and
#    does not include a single-instance lock. If an instance is already active
#    in StatusNotifierWatcher, trigger its "Open No Rush" tray menu action
#    instead of spawning a duplicate window/process.
if command -v busctl >/dev/null 2>&1; then
    sni_items="$(busctl --user get-property \
        org.kde.StatusNotifierWatcher /StatusNotifierWatcher \
        org.kde.StatusNotifierWatcher RegisteredStatusNotifierItems 2>/dev/null || true)"
    sni_dest=""
    for token in $sni_items; do
        case "$token" in
            \"*/org/ayatana/NotificationItem/tray_icon_tray_app_main_tray\")
                dest="${token#\"}"
                dest="${dest%%/org/ayatana/NotificationItem/tray_icon_tray_app_main_tray\"}"
                title="$(busctl --user get-property "$dest" \
                    /org/ayatana/NotificationItem/tray_icon_tray_app_main_tray \
                    org.kde.StatusNotifierItem Title 2>/dev/null || true)"
                case "$title" in
                    *'"no-rush"'*)
                        sni_dest="$dest"
                        break
                        ;;
                esac
                ;;
        esac
    done

    if [ -n "$sni_dest" ]; then
        menu_path="/org/ayatana/NotificationItem/tray_icon_tray_app_main_tray/Menu"
        layout="$(busctl --user call "$sni_dest" "$menu_path" \
            com.canonical.dbusmenu GetLayout iias -- 0 -1 0 2>/dev/null || true)"
        open_id="$(printf '%s\n' "$layout" | awk '
            {
                for (i = 1; i <= NF; i++) {
                    if ($i == "\"Open" && $(i+1) == "No" && $(i+2) == "Rush\"") {
                        for (j = i - 1; j >= 1; j--) {
                            if ($j == "(ia{sv}av)") {
                                print $(j+1)
                                exit
                            }
                        }
                    }
                }
            }
        ')"
        if [ -n "$open_id" ]; then
            if busctl --user call "$sni_dest" "$menu_path" \
                com.canonical.dbusmenu Event isvu -- "$open_id" clicked i 0 0 >/dev/null 2>&1; then
                exit 0
            fi
        fi
    fi
fi

# 2. Prefer native PipeWire GStreamer sink over pulsesink (pipewire-pulse),
#    avoiding audio stream stalls when switching between tracks.
if [ -z "${GST_PLUGIN_FEATURE_RANK:-}" ] && [ -f /usr/lib/gstreamer-1.0/libgstpipewire.so ]; then
    export GST_PLUGIN_FEATURE_RANK=pipewiresink:MAX,pulsesink:NONE
fi

# 3. On COSMIC DE, GTK3 + WebKitGTK native Wayland has maximize/resize issues.
#    Default to XWayland unless the user explicitly overrides GDK_BACKEND.
case "${XDG_CURRENT_DESKTOP:-}" in
    *COSMIC*|*cosmic*)
        if [ -z "${GDK_BACKEND:-}" ] || [ "$GDK_BACKEND" = "wayland,x11" ]; then
            export GDK_BACKEND=x11
        fi
        ;;
esac

exec /usr/lib/no-rush/no-rush "$@"
