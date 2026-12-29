#!/usr/bin/env bash

set -euo pipefail

keybinds=$(hyprctl binds -j | jq -r '
    def hasmod($mods; $bit): (($mods / $bit | floor) % 2) == 1;
    .[] as $bind
    | ($bind.modmask // 0) as $mods
    | ([
        if hasmod($mods; 64) then "SUPER" else empty end,
        if hasmod($mods; 8) then "ALT" else empty end,
        if hasmod($mods; 4) then "CTRL" else empty end,
        if hasmod($mods; 1) then "SHIFT" else empty end
      ] + [
        if ($bind.key // "") != "" then $bind.key
        elif ($bind.keycode // 0) != 0 then "code:\($bind.keycode)"
        else "mouse:\($bind.mouse // "unknown")"
        end
      ]) as $key
    | "\($key | join(" + ")) -> \($bind.dispatcher) \($bind.arg // "")"
')

if pgrep -x rofi > /dev/null; then
    pkill rofi
else
    rofi -dmenu -theme-str 'window {width: 50%;} listview {columns: 1;}' -p "Keybinds" <<< "$keybinds"
fi
