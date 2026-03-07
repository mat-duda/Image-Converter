#!/bin/bash
#Pass array

array_name="$1"

eval "items=(\"\${${array_name}[@]}\")"
if (( ${#items[@]} == 0 )); then
    zenity --warning --text="Lobby empty. Add images first."
    return
fi


#All images to false then marked are true
chk=()
for img in "${items[@]}"; do
    chk+=(FALSE "$img")
done

toconv=$(zenity --list \
    --title="Select JPG to Convert" \
    --checklist --separator="|" \
    --column="Pick" --column="Image File" \
    "${chk[@]}")
[[ -z "$toconv" ]] && return

#Convert using magickImage
IFS="|" read -r -a arr <<< "$toconv"
for img in "${arr[@]}"; do
    if [[ -f "$img" && ${img,,} == *.jpg ]]; then
        png="${img%.*}.png"
        convert "$img" "$png" || zenity --error --text="Failed: $img"
    fi
done
