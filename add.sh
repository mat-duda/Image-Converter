#!/bin/bash
# add.sh - Adds images to the lobby


#Capturing images
array_name="$1"


#Choosing images only *jpg
newsel=$(zenity --file-selection \
    --title="Select Images to Add" \
    --multiple --separator="|" \
    --file-filter="Images |*.jpg")
	
	#If non-empty
if [[ -n "$newsel" ]]; then
#Input separator to | and push to array
    IFS="|" read -r -a addarr <<< "$newsel"
    eval "$array_name+=(\"\${addarr[@]}\")"
fi
