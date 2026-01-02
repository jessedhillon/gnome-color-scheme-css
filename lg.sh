#!/bin/sh
# Looking Glass cannot be opened programmatically in GNOME 41+
# The Eval D-Bus method is restricted for security
#
# Options:
# 1. Use test-nested.sh to run a nested GNOME Shell, then press Alt+F2 and type 'lg'
# 2. Install an extension like "Looking Glass Button"
# 3. Enable unsafe mode (not recommended)
echo "Press Alt+F2 and type 'lg' to open Looking Glass"
echo "Or run ./test-nested.sh to launch a nested GNOME Shell for testing"
