#!/bin/bash

grim /tmp/lock.png
magick /tmp/lock.png -filter Gaussian -blur 0x10 /tmp/lock-blur.png

swaylock \
  --image /tmp/lock-blur.png \
  --scaling fill \
  --clock \
  --indicator \
  --indicator-radius 100 \
  --indicator-thickness 8 \
  --font 'JetBrains Mono' \
  --font-size 28 \
  --text-color '#BFBDB6' \
  --text-clear-color '#BFBDB6' \
  --text-ver-color '#73D0FF' \
  --text-wrong-color '#F07178' \
  --ring-color '#1A1F29' \
  --ring-clear-color '#73D0FF' \
  --ring-ver-color '#73D0FF' \
  --ring-wrong-color '#F07178' \
  --inside-color '#0D1017' \
  --inside-clear-color '#0D1017' \
  --inside-ver-color '#0D1017' \
  --inside-wrong-color '#0D1017' \
  --line-color '#1A1F29' \
  --line-clear-color '#73D0FF' \
  --line-ver-color '#73D0FF' \
  --line-wrong-color '#F07178' \
  --separator-color '#1A1F29' \
  --key-hl-color '#73D0FF' \
  --bs-hl-color '#F07178'
