#!/usr/bin/env bash
# Stay awake (waybar toggle, 2026-11-07): the machine never suspends (idle, lid, suspend requests),
# but hypridle keeps doing its normal job: screen saver, lock, screen off. For long jobs such as
# the AI WAR LAB training. Expires by itself after 7 days so it can't be forgotten forever.
#   StayAwake.sh status | toggle | on | off

CACHE_DIR="${XDG_CACHE_HOME:-$HOME/.cache}/waybar-stay-awake"
PID_FILE="$CACHE_DIR/pid"
UNTIL_FILE="$CACHE_DIR/until_epoch"
SIGNAL=12
DAYS=7

notify_waybar() { pkill -RTMIN+"$SIGNAL" waybar 2>/dev/null || true; }

active() {
	local pid
	[ -f "$PID_FILE" ] || return 1
	pid="$(cat "$PID_FILE" 2>/dev/null)"
	[ -n "$pid" ] && kill -0 "$pid" 2>/dev/null
}

on() {
	active && return 0
	mkdir -p "$CACHE_DIR"
	local secs=$((DAYS * 86400))
	setsid systemd-inhibit --what=sleep:handle-lid-switch --mode=block \
		--who="Stay awake (waybar)" --why="Long job running; screen still locks and turns off" \
		sleep "$secs" >/dev/null 2>&1 &
	printf '%s\n' "$!" > "$PID_FILE"
	printf '%s\n' "$(($(date +%s) + secs))" > "$UNTIL_FILE"
	pgrep -x hypridle >/dev/null 2>&1 || (hypridle >/dev/null 2>&1 &)
	notify-send "Stay awake: on" "No sleep for $DAYS days (screen still locks and turns off)." 2>/dev/null || true
	notify_waybar
}

off() {
	if active; then kill -TERM "$(cat "$PID_FILE")" 2>/dev/null || true; fi
	rm -f "$PID_FILE" "$UNTIL_FILE"
	notify-send "Stay awake: off" "Normal sleep rules again." 2>/dev/null || true
	notify_waybar
}

status() {
	if active; then
		local left=$(( ($(cat "$UNTIL_FILE" 2>/dev/null || date +%s) - $(date +%s)) / 3600 ))
		printf '{"text":"󰅶","tooltip":"Stay awake: on (%dh left)\\nNo sleep; screen still locks and turns off.\\nClick to turn off.","class":"on"}\n' "$left"
	else
		printf '{"text":"󰛊","tooltip":"Stay awake: off\\nClick to keep the machine awake (7 days max).","class":"off"}\n'
	fi
}

case "${1:-status}" in
	on) on ;;
	off) off ;;
	toggle) if active; then off; else on; fi ;;
	*) status ;;
esac
