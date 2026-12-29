#!/usr/bin/env bash

hyprctl eval 'hl.config({ ["decoration.blur.enabled"] = not hl.get_config("decoration.blur.enabled") })' > /dev/null
