
{ lib, config, ... }:

# let 
#   bellSound = "${pkgs.sound-theme-freedesktop}/share/sounds/freedesktop/stereo/bell.oga";
#   bellScript = pkgs.writeShellScript "kitty-bell" ''
#     ${pkgs.pipewire}/bin/pw-play "${bellSound}" &>/dev/null &
#   '';
# in
let
  # Turn a list of kitty actions into one chained keybind
  combine = actions: "combine : " + lib.concatStringsSep " : " actions;

  workspaces = {
    music = {
      key = "ctrl+alt+m";
      actions = [
        "launch --type=tab --tab-title=μ rmpc"
        "launch --location=vsplit --bias=25 --cwd=${config.home.homeDirectory}/Music"
        "nth_window 0"
      ];
    };
    study = {
      key = "ctrl+alt+s";
      actions = [
        "launch --type=tab --tab-title=Σ fish -C 'z Books && bookokrat'"
        "launch --location=vsplit fish -C 'z Logic && nvim Notes'"
      ];
    };
    dashboard = {
      key = "ctrl+alt+d";
      actions = [
        "launch --type=tab --tab-title=Dashboard chroncal" # calcure
        "launch --location=vsplit --bias=30 nvim todo.md" # Add neovim in TODO repo (have TODO be AI managed)
      ];
    };
    # Find new keybind for this
    config = {
      key = "ctrl+alt+space";
      actions = [
        "launch --type=tab --tab-title=Config fish -C 'z Eclipsea && nvim'"
      ];
    };
    git = {
      key = "ctrl+alt+l";
      actions = [
        "launch --type=tab --tab-title=Git --cwd=current lazygit"
        "launch --location=vsplit --cwd=current serie"
        "nth_window 0"
      ];
    };
    practice = {
      key = "ctrl+alt+p";
      actions = [
        "launch --type=tab --tab-title=LeetCode nvim leetcode.nvim"
      ];
    };
    chat = {
      key = "ctrl+alt+c";
      actions = [
        "launch --type=tab --tab-title=π pi"
      ];
    };
    browser = {
      key = "ctrl+alt+b";
      actions = [
        "launch --type=tab --tab-title=β terminal-browser"
      ];
    };

  };
  workspaceBindings = lib.mapAttrs'
    (_: ws: lib.nameValuePair ws.key (combine ws.actions))
    workspaces;
in
{
  programs.kitty = {
    enable = true;
    extraConfig = ''
      include ~/.config/kitty/themes/matugen.conf
      symbol_map U+1D400-U+1D7FF,U+27C0-U+27EF,U+2980-U+29FF JuliaMono
      # symbol_map U+0250-U+02AF,U+1D00-U+1D7F,U+1D80-U+1DBF JuliaMono
      # symbol_map U+2100-U+214F,U+2200-U+22FF,U+2300-U+23FF JuliaMono
      # symbol_map U+2700-U+27BF,U+27C0-U+27EF,U+2980-U+29FF JuliaMono
      # symbol_map U+1D400-U+1D7FF JuliaMono
    '';
    font = {
      name = "JetBrainsMono Nerd Font";
      # name = "JuliaMono";
      size = 12;
    };
    enableGitIntegration = true;
    settings = {
      confirm_os_window_close = 0;
      enable_audio_bell = "yes";
      # command_on_bell = "${bellScript}";
      cursor_shape = "beam";
      cursor_beam_thickness = "1.5";
      # cursor = "#7F00FF";
      cursor_trail = "3";
      cursor_trail_decay = "0.3 0.7";
      cursor_trail_start_threshold = "1";
      # cursor_trail_color = "#00FFFF";
      window_padding_width = "8";
      # input_delay = 0;
      wayland_enable_ime = "no";
      sync_to_monitor = true;
      repaint_delay = "10";
      input_delay = "3";
      background_opacity = 1.0;
      dynamic_background_opacity = "yes";
      allow_remote_control = "socket-only";
      listen_on = "unix:@kitty";
      # listen_on = "unix:@mykitty";
      # listen_on = "unix:/tmp/kitty-{kitty_pid}";
      enabled_layouts = "Splits, Horizontal, Grid";
      remember_window_size = false;
      tab_bar_style = "powerline";
      tab_powerline_style = "round";
    };
    keybindings = {
      "ctrl+shift+t" = "set_background_opacity 0.1";
      "ctrl+shift+o" = "set_background_opacity 1.0";
      "ctrl+alt+t" = "new_tab";
      "ctrl+alt+w" = "detach_tab";
    } // workspaceBindings;
  };

}
