
{ pkgs, ... }:

{
  services = {
    
    # Scheduler
    # scx = {
    #   enable = true;
    #   scheduler = "scx_rustland";
    # };
    # scx-loader = {
    #   enable = true;
    # };

    # OpenSSH Daemon
    openssh = {
      enable = true;
      settings = {
        PasswordAuthentication = true;
        KbdInteractiveAuthentication = true;
      };
    };

    # Tailscale (Mesh VPN)
    tailscale = {
      enable = true;
    };
    resolved = {
      enable = true;
    };

    # Mounting & External Drives
    gvfs = {
      enable = true;
    };
    udisks2 = {
      enable = true;
    };

    # Keymap in x11
    xserver = {
      enable = true;
      xkb = {
        layout = "us";
        variant = "";
      };
      wacom.enable = true;
    };

    # Ensures libinput & wacom modules handle touch and stylus events
    libinput.enable = true;

    # Bluetooth
    blueman = {
      enable = true;
    };

    # Vial for split keyboard
    udev = {
      packages = with pkgs; [
        qmk 
        qmk-udev-rules
        qmk_hid
        via
        vial
      ];
    };

    pipewire = {
      alsa.enable = true;
      extraConfig.pipewire."50-bt-share" = {
        "context.modules" = [
          {
            name = "libpipewire-module-combine-stream";
            args = {
              "combine.mode" = "sink";
              "node.name" = "bt_share";
              "node.description" = "Shared Bluetooth Headphones";
              "combine.latency-compensate" = true;
              "combine.props"."audio.position" = [ "FL" "FR" ];
              "stream.rules" = [
                {
                  matches = [
                    {
                      "media.class" = "Audio/Sink";
                      "node.name" = "~bluez_output.*";
                    }
                  ];
                  actions.create-stream = { };
                }
              ];
            };
          }
        ];
      };
    };

    # Enable SDDM login
    displayManager = {
      sddm = {
        enable = true;
        wayland.enable = false;
        package = pkgs.kdePackages.sddm;
        # theme = "Elegant";
        settings = {
          Theme.CursorTheme = "Sweet-cursors";
        };
        # extraPackages = with pkgs; [
        #   elegant-sddm
        # ];
      };
    };
  };

}
