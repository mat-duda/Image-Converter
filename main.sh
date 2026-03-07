#!/bin/bash
# Author           : Mateusz Duda
# Description      :Bash script that enables to easily add watermarks on images, convert them to different format and resize them.
# Opis
#






while getopts hvq OPT
do
case $OPT in
h)  cat <<EOF
Usage: $(basename "$0") [OPTIONS]

Options:
  -h        Show this help message and exit
  -v        Show version and exit
EOF
exit 1;;
v) echo "$(basename "$0") version 1.0"
exit 1;;
*) echo ”Nieznana opcja.”
exit 1;;
esac
done







#Config file and creating empty array
CONFIG_FILE="$(dirname "$0")/config.txt"
declare -a images=()

# Load saved images from config if exists
if [[ -f "$CONFIG_FILE" ]]; then
    mapfile -t saved < "$CONFIG_FILE"
	#Scanning all values
    for img in "${saved[@]}"; do
		#if image exists add
        [[ -f "$img" ]] && images+=("$img")
    done
fi

#Creation of dialog window
while true; do
    action=$(zenity --list \
        --title="Image Lobby" \
        --column="Image Files" \
        "${images[@]}" \
        --width=1000 --height=600 \
        --ok-label="Resize Images" \
        --extra-button="Add Images" \
        --extra-button="Convert JPG→PNG" \
        --extra-button="Add Watermark" )
    ret=$?
	#Based on option chose do...
    if [[ $ret -eq 1 ]]; then
        case "$action" in
            "Add Images")
                source "$(dirname "$0")/add.sh" images
                ;;
            "Convert JPG→PNG")
                source "$(dirname "$0")/convert.sh" images
                ;;
            "Add Watermark")
                source "$(dirname "$0")/watermark.sh" images
                ;;
            *)
                printf "%s\n" "${images[@]}" > "$CONFIG_FILE"
                break
                ;;
        esac
        continue
    fi

	#If there are images operate on them
    if (( ${#images[@]} == 0 )); then
		#Error
        zenity --warning --text="Lobby is empty. Add images first."
    else
	#Base action
        source "$(dirname "$0")/resize.sh" images
    fi
		#Saving images to config
    printf "%s\n" "${images[@]}" > "$CONFIG_FILE"
done

exit 0
