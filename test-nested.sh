#!/bin/sh
# Run GNOME Shell in a nested Wayland session for testing extensions
# For GNOME 49+, use --devkit flag
# Press Alt+F2, type 'lg' to open Looking Glass in the nested session

MUTTER_DEBUG_DUMMY_MODE_SPECS=1280x720 dbus-run-session -- gnome-shell --nested --wayland
