#!/usr/bin/env bash

hyprctl eval 'hl.config({ ["decoration.active_opacity"] = hl.get_config("decoration.active_opacity") == 1 and 0.9 or 1, ["decoration.inactive_opacity"] = hl.get_config("decoration.active_opacity") == 1 and 0.9 or 1 })' > /dev/null
