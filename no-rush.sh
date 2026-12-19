#!/bin/sh
# 1. Prefer native PipeWire GStreamer sink over pulsesink (pipewire-pulse),
#    avoiding audio stream stalls when switching between tracks.
if [ -z "${GST_PLUGIN_FEATURE_RANK:-}" ] && [ -f /usr/lib/gstreamer-1.0/libgstpipewire.so ]; then
    export GST_PLUGIN_FEATURE_RANK=pipewiresink:MAX,pulsesink:NONE
fi

# 2. On COSMIC DE, GTK3 + WebKitGTK native Wayland has maximize/resize issues.
#    Default to XWayland unless the user explicitly overrides GDK_BACKEND.
case "${XDG_CURRENT_DESKTOP:-}" in
    *COSMIC*|*cosmic*)
        if [ -z "${GDK_BACKEND:-}" ] || [ "$GDK_BACKEND" = "wayland,x11" ]; then
            export GDK_BACKEND=x11
        fi
        ;;
esac

exec /usr/lib/no-rush/no-rush "$@"
