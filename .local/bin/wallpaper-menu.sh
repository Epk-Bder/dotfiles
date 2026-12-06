# Wallpaper switcher script

BGDIR="$HOME/Pictures/wallpapers/"
CHOSEN=$BGDIR$(ls $BGDIR | rofi -dmenu -i -p Wallpaper)

if [[ -d "$CHOSEN" ]]; then
   echo "Not Valid"
   exit 1
fi
ln -sf $CHOSEN ~/.cache/current_wallpaper

pkill swaybg
swaybg -m fill -i ~/.cache/current_wallpaper & disown
