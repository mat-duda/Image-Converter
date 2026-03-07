#!/bin/bash

array_name="$1"
eval "items=(\"\${${array_name}[@]}\")"
if (( ${#items[@]} == 0 )); then
    zenity --warning --text="Lobby is empty. Add images first."
    return
fi

cl=()
for img in "${items[@]}"; do
    cl+=(FALSE "$img")
done

marked=$(zenity --list \
    --title="Select to Resize" \
    --text="Tick which images to change resolution:" \
    --checklist --separator="|" \
    --column="Pick" --column="Image File" \
    "${cl[@]}")
[[ -z "$marked" ]] && return

form=$(zenity --forms \
    --title="New Resolution" \
    --text="Enter width × height (px):" \
    --add-entry="Width" \
    --add-entry="Height")
[[ -z "$form" ]] && return
width=${form%%|*}; height=${form##*|}

if ! [[ "$width" =~ ^[0-9]+$ ]] || ! [[ "$height" =~ ^[0-9]+$ ]]; then
    zenity --error --text="Width and Height must be integers."
    return
fi

IFS="|" read -r -a tod <<< "$marked"
for img in "${tod[@]}"; do
    [[ -f "$img" ]] && convert "$img" -resize "${width}x${height}!" "$img" \
        || zenity --error --text="Failed: $img"
done

zenity --info --text="Resized ${#tod[@]} image(s) to ${width}×${height}."
