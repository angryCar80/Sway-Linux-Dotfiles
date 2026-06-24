#!/bin/sh
mode=$(swaymsg -t get_binding_state 2>/dev/null | sed -n 's/.*"name":"\([^"]*\)".*/\1/p')
title=$(swaymsg -t get_tree | python3 -c "
import json,sys
d=json.load(sys.stdin)
def find_focused(node):
    if node.get('focused') and node.get('type') == 'con':
        return node
    for n in node.get('nodes',[])+node.get('floating_nodes',[]):
        r=find_focused(n)
        if r: return r
    return None
f=find_focused(d)
if f and f.get('name'):
    print(f['name'])
else:
    print('no app')
")
if [ "$mode" != "default" ] && [ -n "$mode" ]; then
  echo "$title | $mode"
else
  echo "$title"
fi
