
{ pkgs, ... }:

let
  screenshot = pkgs.writeShellApplication {
    name = "screenshot";
    runtimeInputs = with pkgs; [ grim slurp satty wl-clipboard jq libnotify coreutils ];
    text = ''
      mode="''${1:?usage: screenshot <screen|area> <save|edit>}"
      action="''${2:-save}"

      dir="$HOME/Pictures/Screenshots"
      mkdir -p "$dir"
      file="$dir/$(date +%Y-%m-%d_%H-%M-%S).png"

      case "$mode" in
        screen)
          # Only the currently focused monitor
          output=$(hyprctl monitors -j | jq -r '.[] | select(.focused) | .name')
          capture() { grim -o "$output" -; }
          ;;
        area)
          geom=$(slurp -d) || exit 0   # Esc / cancel -> quit quietly
          capture() { grim -g "$geom" -; }
          ;;
        *) echo "unknown mode: $mode" >&2; exit 1 ;;
      esac

      case "$action" in
        save)
          capture | tee "$file" | wl-copy --type image/png
          notify-send -a screenshot "Screenshot saved" "$file"
          ;;
        edit)
          capture | satty --filename - \
            --output-filename "$file" \
            --early-exit \
            --copy-command wl-copy \
            --actions-on-enter save-to-clipboard
          ;;
        *) echo "unknown action: $action" >&2; exit 1 ;;
      esac
    '';
  };
in
{
  home.packages = [ screenshot ];

  programs = {
    satty = {
      enable = true;
      settings = {
        general = {
        #   fullscreen = true;
        #   corner-roundness = 12;
          initial-tool = "brush";
        #   output-filename = "/tmp/test-%Y-%m-%d_%H:%M:%S.png";
        };
        color-palette = {
          palette = [ "#00ffff" "#a52a2a" "#dc143c" "#ff1493" "#ffd700" "#008000" ];
        };
      };
    };
  };
}

