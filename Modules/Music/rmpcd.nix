
{ pkgs, lib, inputs, config, ... }:

{
  systemd.user.services.rmpcd = {
    Unit = {
      Description = "rmpc companion daemon";
      After = [ "mpd.service" ];
      Wants = [ "mpd.service" ];
    };
    Service = {
      ExecStart = "${inputs.rmpc.packages.${pkgs.stdenv.hostPlatform.system}.rmpcd}/bin/rmpcd"; # or inputs.rmpc.packages.${pkgs.system}.rmpcd
      Environment = [
        "PATH=${lib.makeBinPath [ pkgs.git pkgs.curl pkgs.coreutils ]}"
        "SSL_CERT_FILE=${pkgs.cacert}/etc/ssl/certs/ca-bundle.crt"
      ];
      Restart = "on-failure";
      RestartSec = 3;
    };
    Install = {
      WantedBy = [ "default.target" ];
    };
  };

  xdg.configFile."rmpcd/init.lua" = {
    text = ''
      ---@type Config
      local config = {
          -- Point rmpcd to your mpd server
          address = "127.0.0.1:6600",
      }

      -- Enable mpris support
      config.mpris = true

      -- Prevent screen lock and idle suspend while MPD is playing
      -- config.inhibit_idle = true

      -- Disable TCP keepalive on the MPD socket (enabled by default)
      -- config.enable_keepalive = false

      -- Automatically increment play count on song change
      -- Also see https://github.com/rmpc-org/rmpcd-playcount
      -- rmpcd.install({ url = "https://github.com/rmpc-org/rmpcd-playcount.git" })
      ---@type PlaycountPluginHandle
      local playcount = rmpcd.install({ url = "https://github.com/rmpc-org/rmpcd-playcount.git" })
      playcount:setup({
          enabled = true,
      })

      -- Install last fm scrobbling plugin
      -- For now you have to request an API key yourself due to Last.fm's insane API
      -- design https://www.last.fm/api/account/create
      -- Also see https://github.com/rmpc-org/rmpcd-lastfm
      -- ---@type LastFmPluginHandle
      -- local lastfm = rmpcd.install({ url = "https://github.com/rmpc-org/rmpcd-lastfm.git" })
      -- lastfm:setup({
      --     api_key = "<your api key>",
      --     shared_secret = "<your shared secret>",
      -- })

      -- Install notification on song change plugin
      -- Also see https://github.com/rmpc-org/rmpcd-notify
      rmpcd.install({ url = "https://github.com/rmpc-org/rmpcd-notify.git" })

      -- Install the auto lyrics download plugin
      -- Also see https://github.com/rmpc-org/rmpcd-lyrics
      -- rmpcd.install({ url = "https://github.com/rmpc-org/rmpcd-lyrics.git" })
      ---@type LyricsPluginHandle
      local lyrics = rmpcd.install({ url = "https://github.com/rmpc-org/rmpcd-lyrics.git" })
      lyrics:setup({
          enabled = true,
          -- Should be the same directory as `lyrics_dir` in your rmpc config. Has to be an absolute path,
          -- `~` is not expanded. You can use `util.deserialize_ron` to read your rmpc config to keep the
          -- two values in sync, but expand `~` in it yourself.
          lyrics_dir = os.getenv("HOME") .. "/Music/Lyrics",
          -- Debounce the downloads so they do not spam LRCLIB when quickly changing songs. Set to 0 to
          -- disable.
          debounce_delay = 1000,
      })

      -- Install the last played time tracking plugin
      -- Also see https://github.com/rmpc-org/rmpcd-lastplayed
      -- rmpcd.install({ url = "https://github.com/rmpc-org/rmpcd-lastplayed.git" })

      -- Discord Presence 
      rmpcd.install({ url = "https://github.com/rmpc-org/rmpcd-discord-rich-presence.git" })

      return config
    '';
  };
}
