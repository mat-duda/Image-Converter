#!/bin/bash
# watermark.sh - Adds text or image watermark

#Copying all image paths into items
array_name="$1"
eval "items=(\"\${${array_name}[@]}\")"

#If zero elements leave
if (( ${#items[@]} == 0 )); then
    zenity --warning --text="Lobby empty. Add images first."
    return
fi

#Dialog window with text or image if cancel return
wtype=$(zenity --list --title="Watermark Type" --column="Type" Text Image)
[[ -z "$wtype" ]] && return

#If text type text 
if [[ "$wtype" == "Text" ]]; then
    wm_text=$(zenity --entry --title="Watermark Text" --text="Enter watermark text:")
    [[ -z "$wm_text" ]] && return
else
#Else choose image
    wm_img=$(zenity --file-selection --title="Select Watermark Image" \
                     --file-filter="Images | *.jpg")
    [[ -z "$wm_img" ]] && return
fi
#All images to false
chk=()
for img in "${items[@]}"; do
    chk+=(FALSE "$img")
done

#Choosing images from dialog window
target=$(zenity --list \
    --title="Select Images to Watermark" \
    --checklist --separator="|" \
    --column="Pick" --column="Image File" \
    "${chk[@]}")
[[ -z "$target" ]] && return

#Splitting string into array
IFS="|" read -r -a tarr <<< "$target"
for img in "${tarr[@]}"; do
    if [[ -f "$img" ]]; then
        if [[ "$wtype" == "Text" ]]; then
		#Add text watermark
            convert "$img" -gravity southeast -pointsize 24 \
                -fill white -annotate +10+10 "$wm_text" "$img" \
                || zenity --error --text="Failed watermark: $img"
        else
		#Add image watermark
            convert "$img" "$wm_img" -gravity southeast -geometry +10+10 \
                -composite "$img" 
        fi
    fi
done
