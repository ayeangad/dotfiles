#!/bin/bash
# Go to workspace $1: if it's already visible on another monitor, move focus there;
# otherwise pull it onto the currently focused monitor.
A=/opt/homebrew/bin/aerospace
if "$A" list-workspaces --monitor all --visible | grep -qx "$1"; then
  "$A" workspace "$1"
else
  "$A" summon-workspace "$1"
fi
