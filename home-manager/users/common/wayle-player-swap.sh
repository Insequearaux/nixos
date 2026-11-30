#!/usr/bin/env bash
# Adjust these two commands to match your `wayle media --help` subcommands:
# Example assuming a list command and a select/set command:
#
mapfile -t players < <(wayle media list)
activer=($(wayle media active))
players=("${players[@]:1}")
active=${activer[2]}

#for i in "${!players[@]}"; do
#  echo ${players[$i]}
#done
count=${#players[@]}
(( count <= 1 )) && exit 0

## Find position of current index in the players array
pos=0
for i in "${!players[@]}"; do
  if [[ "${players[$i]}" == *"$active"* ]]; then
    pos=$i
    break
  fi
done

if [[ "$1" == "next" ]]; then
  next_pos=$(( (pos + 1) % count +1))
else
  next_pos=$(( (pos - 1 + count) % count +1))
fi
#
## Replace with your exact index-setting subcommand (e.g., `wayle media select` or `wayle media set`)
wayle media active ${next_pos}
