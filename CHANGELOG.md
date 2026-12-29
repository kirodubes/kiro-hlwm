# Changelog

All notable changes to **kiro-hlwm** are documented here. Dates are `YYYY.MM.DD`,
newest first.

## 2026.12.29

### Dialogs open in the middle of the screen

- **What Changed:** a question window, such as the installer's "Install Now", opened in the top left corner. It now opens in the centre.
- **Technical Details:** `floatplacement=center` on the dialog rule only; other floating windows keep `smart`. Tested on a virtual
  1920x1080 screen: a dialog moved from 5,5 to 883,490. New users get it; existing users keep their own configuration.
- **Files Modified:** `autostart`, `CHANGELOG.md`

## 2026.12.26

### Super + Ctrl + Shift + V: Virtual Machine Tweak Tool

- **What Changed:** Super + Ctrl + Shift + V opens the Virtual Machine Tweak Tool (Erik), next to G for the Gaming Tweak Tool, the same key on every Kiro
  desktop. With Virtual Machine Tweak Tool Premium installed it opens Premium.
- **Technical Details:** the key was free here. New users get it; existing users keep their own configuration.
- **Files Modified:** `autostart`, `keybindings.txt`, `CHANGELOG.md`

## 2026.12.21

### What Changed
- **Super+Ctrl+Space opens the Variety wallpaper selector, as on ohmychadwm and every other X11 TWM.** It ran
  `split explode`; that key is gone, not moved (Erik). The keybindings sheet lists the selector under Wallpaper.

### Files Modified
- `etc/skel/.config/herbstluftwm/autostart`, `etc/skel/.config/herbstluftwm/keybindings.txt`

## 2026.12.20

### What Changed
- **Super+Ctrl+Shift+G opens the Gaming Tweak Tool.** The key runs `gaming-tweak-tool`; when the paid Premium is installed the same command opens Premium. It sits next to Super+Ctrl+S (kiro-keybindings) and is listed in the keybindings cheatsheet.

### Technical Details
- Added in the same syntax as the existing `kiro-keybindings` (Super+Ctrl+S) binding, directly after it; no existing Super+Ctrl+Shift+G binding was present. Cheatsheet line: `super + ctrl + shift + g  gaming-tweak-tool (Steam, GameMode, game tweaks)`.

### Files Modified
- `etc/skel/.config/herbstluftwm/autostart`, `etc/skel/.config/herbstluftwm/keybindings.txt`

## 2026.12.19

### What Changed
- **The keys every Kiro tiling WM has now work on herbstluftwm too:** Alt+F2 opens the app finder
  (xfce4-appfinder), Ctrl+Shift+Escape the task manager (xfce4-taskmanager), Super+Ctrl+Print flameshot, and
  Ctrl+Shift+Print the interactive gnome-screenshot (it was flameshot, which moves to Super+Ctrl+Print, as on the
  other editions). Found while preparing the KiroTux herbstluftwm ISO (key compare with the released editions).
  New installs get it; an existing user copies the lines from `/etc/skel/.config/herbstluftwm/autostart`.
- **No line across the wallpaper with a dock look.** fastcompmgr now starts with `-C` (no shadow on docks), as on
  bspwm and dusk, where Plank's tall window drew a horizontal shadow line over the wallpaper. Same in the Super+G
  toggle. herbstluftwm keeps the dock (it is not in the Premium app's no-dock list).
- **The default wallpaper is the Kiro wallpaper now**, as on bspwm, i3, Leftwm and qtile. It was a small square
  Kiro logo (1024x1024) that `--bg-fill` cropped and blew up on a wide screen (seen on the KiroTux live ISO).
  A wallpaper you picked yourself stays: `~/.fehbg` still wins.
- **The tray stays on one screen.** Every bar had the tray, so the first bar to start took it and it hopped between
  screens (right screen at login, middle after a reload, on a three-screen test box). Now the primary screen's bar
  has it (else the first screen's); the other screens show the same bar without it. New logins and reloads only
  after copying the two polybar files from `/etc/skel/.config/herbstluftwm/polybar/`.
- **Notifications no longer cover the bar's clock.** herbstluftwm tells apps nothing about the bar's space, so
  popups appeared at the very top right, over the clock (three-screen test box). They now show at the bottom right,
  unless you picked a place for them yourself.

- **No border left behind on an empty frame.** Closing the last window of a split frame with Super+Q kept the
  frame, and Super+A (split below) made a new empty one; either way a thin frame border stayed on the wallpaper
  with nothing in it (seen on picard). Super+Q (and Super+Shift+Q / Super+Shift+C) now removes the frame when it
  is left empty, and empty frames draw no border at all. Existing users copy the autostart from skel.
- **Drag any window to another screen with Super + left mouse, as on ohmychadwm.** herbstluftwm only let you drag
  floating windows; a tiled one did nothing. Now a tiled window comes along while you drag it and tiles again
  where you let go: next to the window under the pointer, on whichever screen that is. Floating windows move as
  before. New keys Super+Shift+comma / Super+Shift+period send the window to the screen on the left / right.
  Tried on riker (three screens). Existing users copy `autostart` and `scripts/drag-window.sh` from skel.

### Technical Details
- Four `hc keybind` lines in `autostart` (launchers, window management and screenshot sections), with the same
  lines in `keybindings.txt`. All four apps are already on the KiroTux X11 ISOs. Same change in the twin.
- `fastcompmgr -c -C` in `autostart` and `scripts/fastcompmgr-toggle.sh` (same flag as kiro-bspwm 26.12-08).
- Wallpaper fallback `feh --bg-fill /usr/share/backgrounds/kiro/kiro-wallpaper.jpg` (3840x2160, kiro-system-files,
  already a dependency of every Kiro ISO); `bg/kiro.jpg` stays in the package for users whose `.fehbg` names it.
- `polybar/config.ini`: `[bar/secondary]` inherits `bar/main` with `modules-right` minus `systray` (Premium's fallback
  fonts in `bar/main` reach it through `inherit`). `polybar/launch.sh` picks the `(primary)` output from
  `polybar --list-monitors`, else the first, for `main`; every other output runs `secondary`.
- `autostart`: `xfconf-query -c xfce4-notifyd -p /notify-location -n -t string -s bottom-right`, only when the
  property is unset, before xfce4-notifyd starts. herbstluftwm 0.9.6 has no `_NET_WORKAREA`, and notifyd 0.9.7 places
  popups in `gdk_monitor_get_workarea` with no offset setting.
- Close binds use `close_and_remove` instead of `close`; `show_frame_decorations` is `nonempty` instead of
  `focused_if_multiple` (that one drew the focused frame's border whenever a tag had two frames, empty or not).
  Tried live on picard first: no outline after a split or after closing, a window in a split frame keeps its
  border. A frame emptied by an app quitting by itself also stays invisible now; Super+W still merges it away.
- `mousebind $Mod-Button1 call substitute WID clients.dragged.winid spawn scripts/drag-window.sh WID`. The script
  floats a tiled client, starts `drag WID move` (returns at once), waits until `clients.dragged` is gone (button
  released), takes the pointer from `xdotool getmouselocation`, picks the monitor from `list_monitors`, `jumpto`s
  the tiled client under the pointer on that monitor's tag (else `focus_monitor`), then unfloats and `bring`s it.
  An empty frame under the pointer can't be found (frames have no geometry attribute), so the window goes into
  that screen's focused frame. A Super+click without moving leaves the window where it was.
- `shift_to_monitor -l` / `-r`, not `-1` / `+1`: herbstluftwm numbers monitors in detection order (riker: 0 =
  middle, 1 = left, 2 = right), so `-1` jumped to the wrong screen. The directions stop at the outer screen, no
  wrap. `drag-window.sh` runs under the WM with no terminal: banner + `set -euo pipefail`, no colours or logging
  (listed in Kiro-HQ TEMPLATE_EXCLUSIONS.md).

### Files Modified
- `etc/skel/.config/herbstluftwm/autostart`
- `etc/skel/.config/herbstluftwm/keybindings.txt`
- `etc/skel/.config/herbstluftwm/scripts/fastcompmgr-toggle.sh`
- `etc/skel/.config/herbstluftwm/polybar/config.ini`
- `etc/skel/.config/herbstluftwm/polybar/launch.sh`
- `etc/skel/.config/herbstluftwm/scripts/drag-window.sh` (new)

## 2026.12.10

### What Changed
- **Ctrl+Alt+H opens the Kiro TWM Tweak Tool** (resolution, wallpaper, and herbstluftwm's gap, border width and
  border colours). `autostart` runs the tool's `kiro-settings.sh` at the end of the Theme section, so the values
  you pick there come back at every login and reload. The same change is in the twin kiro-hlwm-nemesis.
- **The installer starts by itself on the live ISO.** A hlwm-only ISO built with KIB has no XFCE to launch
  Calamares, so the live session had nothing to install with. The session now starts it, the same way ohmychadwm
  and kiro-chadwm do.
  The same change is in the twin kiro-hlwm-nemesis, so a later promotion keeps it.

### Technical Details
- The settings file is run with `sh`, not sourced (a broken file cannot stop the rest of autostart), and only
  when it exists. Users who already have `~/.config/herbstluftwm` keep their own autostart; the tool's page offers
  an "Add settings hook" button for them.
- Right after the polkit agent: `[ -d /run/archiso/bootmnt ] && ! pgrep -x calamares >/dev/null && calamares_polkit -d -style kvantum`.
  The bootmnt folder exists only in the live session, so on an installed system the line does nothing; nothing has
  to remove it after the install. After the polkit agent, because `calamares_polkit` asks for the password through
  pkexec. The `pgrep` guard keeps a reload of the autostart from opening a second installer.
- Existing users keep their own config (skel is copied once): only new users and fresh installs get the line.

### Files Modified
- `etc/skel/.config/herbstluftwm/autostart`
- `etc/skel/.config/herbstluftwm/keybindings.txt`
- `etc/skel/.config/herbstluftwm/autostart`

## 2026.12.08

### What Changed
- **Own "Kiro Herbstluftwm" login entry.** It creates the config folder at login when it is missing (a desktop installed after the user was made never got it from skel), and the plain upstream entry is hidden by a pacman hook.
- **Several screens:** one herbstluftwm monitor per screen (a window no longer spans all screens), and each screen's bar shows that screen's tags.
- Bar: icons for volume, memory, CPU and date; starts for every user.
- App menu (Super+D and a bar icon), mic-mute key, Variety keys Alt+N/P/F/T, brightness keys limited to the backlight.

### Technical Details
- Promoted from the testing twin kiro-hlwm-nemesis (d83d725): its tested files copied in, not merged, so the twin's docs and package name stay there.
- Recipe (KIRO-PKG-BUILD-APPS): the `usr/` copy step and the hide step in `readme.install`.
- Tested on the twin on picard and riker (logins as new and existing users, break test, ATT install test 2026-12-08).

### Files Modified
- `etc/skel/.config/herbstluftwm/autostart`
- `etc/skel/.config/herbstluftwm/keybindings.txt`
- `etc/skel/.config/herbstluftwm/polybar/config.ini`
- `etc/skel/.config/herbstluftwm/polybar/launch.sh`
- `etc/skel/.config/herbstluftwm/polybar/scripts/herbstclient-tags.sh`
- `etc/skel/.config/herbstluftwm/rofi/colors.rasi`
- `etc/skel/.config/herbstluftwm/rofi/leftwm/colors.rasi`
- `etc/skel/.config/herbstluftwm/rofi/leftwm/launcher2.rasi`
- `usr/bin/kiro-hlwm-hide-upstream-session`
- `usr/bin/kiro-hlwm-session`
- `usr/share/libalpm/hooks/kiro-hlwm-hide-upstream-session.hook`
- `usr/share/xsessions/kiro-herbstluftwm.desktop`

## 2026.10.25

### A bar on every monitor, and the wallpaper always loads

**What Changed.** On two monitors both polybars opened on the same screen, one on top of the other, so the second screen had no bar. Now each monitor gets its own bar showing its own tags. Separately, herbstluftwm could start with a plain grey background: a `~/.fehbg` left by Variety in another desktop points at a temporary image that Variety had already deleted. The default Kiro wallpaper is now used whenever restoring `.fehbg` fails, not only when the file is missing. Both were found by logging into every desktop on a dual-monitor test box and taking screenshots.

**Technical Details.** `polybar/launch.sh` now loops over `polybar --list-monitors` instead of `herbstclient list_monitors`. Each bar gets the output name as `MONITOR` (`[bar/main]` gains `monitor = ${env:MONITOR:}`) and herbstluftwm's index for the same geometry as `HLWM_MONITOR`, which the tags module passes to `herbstclient-tags.sh` (`${env:HLWM_MONITOR:0}`). Before, the index went into `MONITOR` and the config never read it. In `autostart`, `{ [ -f ~/.fehbg ] && sh ~/.fehbg; } || feh --bg-fill bg/kiro.jpg`. Tested on the test box: two bars, Kiro wallpaper with a stale `.fehbg`.

**Files Modified.** `etc/skel/.config/herbstluftwm/polybar/launch.sh`, `etc/skel/.config/herbstluftwm/polybar/config.ini`, `etc/skel/.config/herbstluftwm/autostart`, `CLAUDE.md`

## 2026.10.22

### Power menu key calls kiro-powermenu

**What Changed.** Super+Shift+X now runs `kiro-powermenu` instead of the old name `edu-powermenu`, and the keybindings cheatsheet says so. The package now depends on `kiro-powermenu`, so the menu is always installed with this desktop.

**Technical Details.** Plain rename of the command. `kiro-powermenu` still ships `edu-powermenu` as a second command, so configs users already have in `~/.config` keep working.

**Files Modified.** `etc/skel/.config/herbstluftwm/keybindings.txt`, `etc/skel/.config/herbstluftwm/autostart`

## 2026.07.18

### What Changed

Initial config package — the herbstluftwm (hlwm) edition of Kiro, minted through
`/kiro-create-x11-twm`. Second X11 tiling-WM edition after kiro-dusk.

### Technical Details

- **Config-file family** (herbstluftwm is a distro package): copy-only, `arch=any`,
  no compile. Relies on the upstream `herbstluftwm.desktop` session file rather
  than shipping its own (avoids a duplicate greeter entry).
- Single `~/.config/herbstluftwm/autostart` fuses the WM config (keybindings,
  rules, tags, theme via `herbstclient`) with the AUTOSTART_TEMPLATE common body
  (tray applets, fastcompmgr, feh wallpaper, numlockx, polkit). "Called-by-WM"
  autostart family — no separate run.sh, no WM loop.
- Keybindings modelled on the ohmychadwm master set, SUPER (Mod4) modifier,
  translated into herbstluftwm vocabulary. QWERTY default with `be`→AZERTY
  number-row auto-detection.
- polybar status bar (self-contained in the config dir) with a clickable
  herbstclient-driven tags module.
- rofi launcher theme, fastcompmgr compositor toggle, Kiro wallpaper default.
- `super+shift+d` opens the same rofi launcher as `super+d` (both bound to rofi).
- Default frame layout is **horizontal** (windows side by side), not the stock
  vertical — set via `default_frame_layout horizontal` before the tags are created
  so tags 2-9 adopt it on first login. The initial "default" tag (tag 1) is created
  by herbstluftwm *before* autostart runs and keeps the compiled vertical default,
  so an explicit `hc set_layout horizontal` after the rename levels tag 1 too
  (verified live on the Kiro VM: tag 1 was vertical while 2-9 were horizontal).
- polybar right modules now carry text labels (`VOL` / `RAM` / `CPU`) instead of
  the intended nerd-font icons, which the editor stripped to blank — the bar read
  as bare, unlabelled percentages.

### Files Modified

- Initial commit — full `etc/skel/.config/herbstluftwm/` tree + scaffold.
