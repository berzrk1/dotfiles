#!/bin/sh
# Save the kitty scrollback (ANSI text on stdin) as a colored HTML page in
# ~/Documents/kitty-logs, using the palette and font of the deployed kitty.conf.
conf="${XDG_CONFIG_HOME:-$HOME/.config}/kitty/kitty.conf"
dir="$HOME/Documents/kitty-logs"

command -v aha >/dev/null 2>&1 || exit 1
mkdir -p "$dir"
out="$dir/$(date +%Y-%m-%d_%H-%M-%S).html"

css=$(awk '
  $1 ~ /^(foreground|background|color([0-9]|1[0-5]))$/ && $2 ~ /^#[0-9a-fA-F]+$/ { c[$1] = $2 }
  $1 == "font_family" { sub(/^font_family[ \t]+/, ""); font = $0 }
  END {
    split("dimgray red green yellow blue purple cyan white", fg, " ")
    split("black red green yellow blue purple cyan white", bg, " ")
    printf "html,body{margin:0;background:%s;color:%s}\n", c["background"], c["foreground"]
    printf "pre{margin:0;padding:1rem;font:14px/1.3 \"%s\",monospace;white-space:pre-wrap;overflow-wrap:anywhere}\n", font
    printf ".inverted{color:%s}.bg-inverted{background:%s}\n", c["background"], c["foreground"]
    print ".bold{font-weight:bold}.italic{font-style:italic}.underline{text-decoration:underline}.crossed-out{text-decoration:line-through}"
    for (i = 1; i <= 8; i++) {
      printf ".%s{color:%s}.bg-%s{background:%s}", fg[i], c["color" i - 1], bg[i], c["color" i - 1]
      printf ".highlighted.%s{color:%s}.highlighted.bg-%s{background:%s}\n", fg[i], c["color" i + 7], bg[i], c["color" i + 7]
    }
  }' "$conf")

{
  printf '<!DOCTYPE html>\n<html><head><meta charset="utf-8"><title>%s %s</title>\n<style>\n%s\n</style></head><body><pre>\n' \
    "$(hostname)" "$(date '+%Y-%m-%d %H:%M:%S')" "$css"
  aha --stylesheet --no-header
  printf '</pre></body></html>\n'
} > "$out"
