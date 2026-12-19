#!/bin/bash
set -euo pipefail
##################################################################################################################
# Author : Erik Dubois
# Website : https://kiroproject.be
##################################################################################################################
#
#   DO NOT JUST RUN THIS. EXAMINE AND JUDGE. RUN AT YOUR OWN RISK.
#
##################################################################################################################
#
# Purpose: super + left mouse drag. A floating window moves as usual. A tiled window floats while it is
#          dragged and, on release, tiles again where the pointer is: next to the window under the pointer,
#          or in the focused frame of that monitor. Called by `mousebind $Mod-Button1 call` in autostart
#          with the clicked window id.
# Why:     herbstluftwm's own `move` only drags floating windows; this gives the ohmychadwm feel
#          (moveorplace): drag any window to any frame or screen.
#
##################################################################################################################

hc() { herbstclient "$@"; }

wid="$1"

if [[ "$(hc attr "clients.$wid.floating")" == true ]]; then
    hc drag "$wid" move
    exit 0
fi

hc set_attr "clients.$wid.floating" true
hc drag "$wid" move

# drag returns at once; the drag is over when herbstluftwm drops clients.dragged (button released)
while hc attr clients.dragged >/dev/null 2>&1; do
    sleep 0.05
done

eval "$(xdotool getmouselocation --shell)"

# monitor under the pointer ("0: 1920x1080+1920+0 with tag ...")
mon=""
while read -r idx geo _; do
    IFS='x+' read -r w h mx my <<< "$geo"
    if (( X >= mx && X < mx + w && Y >= my && Y < my + h )); then
        mon="${idx%:}"
        break
    fi
done < <(hc list_monitors)
[[ -n "$mon" ]] || mon="$(hc attr monitors.focus.index)"
tag="$(hc attr "monitors.$mon.tag")"

# a tiled window under the pointer on that tag: its frame is the target
target=""
for c in $(hc attr clients | grep -o '0x[0-9a-f]*' | sort -u); do
    [[ "$c" == "$wid" ]] && continue
    [[ "$(hc attr "clients.$c.tag")" == "$tag" ]] || continue
    [[ "$(hc attr "clients.$c.floating_effectively")" == false ]] || continue
    IFS='x+' read -r w h cx cy <<< "$(hc attr "clients.$c.content_geometry")"
    if (( X >= cx && X < cx + w && Y >= cy && Y < cy + h )); then
        target="$c"
        break
    fi
done

if [[ -n "$target" ]]; then
    hc jumpto "$target"
else
    hc focus_monitor "$mon"
fi
hc set_attr "clients.$wid.floating" false
hc bring "$wid"
