#!/usr/bin/env bash
# launch.sh — (re)start polybar for the herbstluftwm session, one bar per monitor.
# Called from ../autostart on login and on every `herbstclient reload`.

CONFIG=~/.config/herbstluftwm/polybar/config.ini
# Per-user log: a shared /tmp file is owned by whoever logged in first, and the
# redirect then fails for everyone else, so their polybar never starts.
LOG=${XDG_RUNTIME_DIR:-/tmp}/polybar-hlwm.log

# Kill any running instance and wait for it to fully exit.
polybar-msg cmd quit >/dev/null 2>&1
killall -q polybar
# Only our own bars: another logged-in user's polybar would keep this loop waiting forever.
while pgrep -u "$UID" -x polybar >/dev/null; do sleep 0.2; done

# Launch one bar per connected monitor. polybar places a bar by output name (MONITOR=HDMI-A-1);
# the tags module needs herbstluftwm's index for that same screen (HLWM_MONITOR), matched on geometry.
# Passing the index as MONITOR put every bar on the same screen.
# The tray goes on one bar only (bar "main"): with a tray on every bar the first bar to start took it, so it hopped
# between screens. The primary output gets it, else the first one; the others run "secondary" (no tray).
if type herbstclient >/dev/null 2>&1; then
    monitors=$(polybar --list-monitors)
    primary=$(awk '/\(primary\)/ { sub(":", "", $1); print $1; exit }' <<<"$monitors")
    [ -n "$primary" ] || primary=$(awk 'NR == 1 { sub(":", "", $1); print $1 }' <<<"$monitors")
    while read -r name geometry _; do
        index=$(herbstclient list_monitors | awk -v g="$geometry" '$2 == g { sub(":", "", $1); print $1; exit }')
        bar=secondary
        [ "${name%:}" = "$primary" ] && bar=main
        MONITOR=${name%:} HLWM_MONITOR=${index:-0} \
            polybar --reload -c "$CONFIG" "$bar" >>"$LOG" 2>&1 &
    done <<<"$monitors"
else
    polybar --reload -c "$CONFIG" main >>"$LOG" 2>&1 &
fi
