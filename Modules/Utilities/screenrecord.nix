
{ pkgs, ... }:

let
  recorder = pkgs.writeShellApplication {
    name = "recorder";
    runtimeInputs = with pkgs; [ wl-screenrec slurp jq libnotify procps coreutils ];
    text = ''
      mode="$1"

      # If a recording is running, stop it (SIGINT lets wl-screenrec finalize the file)
      if pkill -INT -x wl-screenrec; then
        exit 0
      fi

      dir="$HOME/Videos/Recordings"
      mkdir -p "$dir"
      file="$dir/$(date +%Y-%m-%d_%H-%M-%S).mp4"

      notify-send -a recorder "Recording started"

      case "$mode" in
        screen)
          output=$(hyprctl monitors -j | jq -r '.[] | select(.focused) | .name')
          wl-screenrec -o "$output" -f "$file" || true
          ;;
        area)
          geom=$(slurp) || exit 0
          wl-screenrec -g "$geom" -f "$file" || true
          ;;
        *)
          echo "usage: recorder <screen|area>" >&2
          exit 1
          ;;
      esac

      notify-send -a recorder "Recording saved" "$file"
    '';
  };
in
{
  home.packages = [ recorder ];
}
