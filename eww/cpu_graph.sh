#!/bin/bash
HISTFILE="/tmp/eww_cpu_hist"
BARS="▁▂▃▄▅▆▇█"
WIDTH=14

cpu=$(top -bn1 | grep 'Cpu(s)' | awk '{print int($2)}')

if [ -f "$HISTFILE" ]; then
    hist=$(cat "$HISTFILE")
else
    hist=""
fi

hist="$hist $cpu"
hist=$(echo $hist | tr ' ' '\n' | tail -$WIDTH | tr '\n' ' ')
echo "$hist" > "$HISTFILE"

result=""
for val in $hist; do
    idx=$(( val * 7 / 100 ))
    [ $idx -gt 7 ] && idx=7
    bar=$(echo "$BARS" | cut -c$((idx+1)))
    result="${result}${bar}"
done

echo "$result"
