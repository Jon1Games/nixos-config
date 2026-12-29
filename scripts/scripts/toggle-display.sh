#!/usr/bin/env bash

MONITOR="eDP-1"

if hyprctl monitors | grep -q "^Monitor $MONITOR"; then
    hyprctl eval 'hl.monitor({ output = "eDP-1", disabled = true })'
else
    hyprctl eval 'hl.monitor({ output = "eDP-1", mode = "preferred", position = "auto", scale = 1 })'
fi
