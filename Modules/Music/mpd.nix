
{ config, ... }:

{
  services.mpd = {
    enable = true;
    musicDirectory = "${config.home.homeDirectory}/Music";
    dbFile = "${config.xdg.dataHome}/mpd/database";
    network.startWhenNeeded = true;
    extraConfig = ''
      auto_update "yes"
      auto_update_depth "10"

      sticker_file "${config.xdg.dataHome}/mpd/sticker.sql"

      audio_output {
        type "pipewire"
        name "Pipewire Output"
      }

      audio_output {
        type   "fifo"
        name   "my_fifo"
        path   "/tmp/mpd.fifo"
        format "44100:16:2"
      }
    '';
  };
}
