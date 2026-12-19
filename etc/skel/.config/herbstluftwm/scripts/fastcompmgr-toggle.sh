#!/bin/bash
if pgrep -x "fastcompmgr" > /dev/null
then
	killall fastcompmgr
else
	fastcompmgr -c -C &  # -C: no shadow on the dock (line across the wallpaper)
fi
