while inotifywait -e close_write,moved_to,create ~/.config/waybar; do
    killall -SIGUSR2 waybar
done
