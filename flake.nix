
# TODO: 
#   - Finish Hyprland Configuration
#   - Setup Gaming config 
#   - Add (& configure):  
#     - Zen Browser
#     - Spotify (Spicetify)
#     - Vesktop 
#     - Dolphin 
#   - Add machines to flake 
#     - Laptop: Phi 
#     - Gaming PC: Alpha 
#       - Caelestia/Noctalia Shell (?)
#     - Mac Mini: Mu 
#       - Configure settings (debloat as much as possible)
#       - Minecraft Servers 
#       - WireGuard/Pi-Hole 
#       - Forgejo 
#       - Headscale/Tailscale 
#       - Sunshine/Moonlight 

# let 
#   mkHost = {
#     # General machine configuration stuffs here
#   };
{
  description = "Eclipsea NixOS Configuration";

  inputs = {
    
    # Nixpkgs
    nixpkgs = {
      url = "nixpkgs/nixos-unstable";
    };

    nix-darwin = {
      url = "github:nix-darwin/nix-darwin/master";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Home-Manager
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # CachyOS Kernel
    nix-cachyos-kernel = {
      url = "github:xddxdd/nix-cachyos-kernel/release";
    };

    # Hyprland
    hyprland = {
      url = "github:hyprwm/Hyprland";
    };

    hyprgrass = {
      url = "github:horriblename/hyprgrass";
      inputs.hyprland.follows = "hyprland"; # IMPORTANT
    };

    # Nixvim
    nixvim = {
      url = "github:nix-community/nixvim";
      # inputs.nixpkgs.follows = "nixpkgs";
    };

    # Matugen
    matugen = {
      url = "github:/InioX/Matugen";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Sops-nix (secrets)
    sops-nix = {
      url = "github:Mic92/sops-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Silent SDDM Theme 
    calmSDDM = {
      url = "github:delta-psi/CalmSDDM";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # terminal-rain-lightning flake
    terminal-rain.url = "github:delta-psi/terminal-rain-lightning-flake";

    # tuido-tui flake 
    tuido.url = "github:delta-psi/tuido-flake";

    # Spicetify-Nix
    spicetify-nix = {
      url = "github:Gerg-L/spicetify-nix";
    };

    # Zen Browser
    zen-browser = {
      url = "github:0xc000022070/zen-browser-flake";
      inputs = {
        nixpkgs.follows = "nixpkgs";
        home-manager.follows = "home-manager";
      };
    };

    # Firefox extensions via rycee's NUR repository
    firefox-addons = {
      url = "gitlab:rycee/nur-expressions?dir=pkgs/firefox-addons";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nix-vscode-extensions = {
      url = "github:nix-community/nix-vscode-extensions";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Noctalia Shell 
    # noctalia = {
    #   url = "github:noctalia-dev/noctalia/legacy-v4";
    #   inputs.nixpkgs.follows = "nixpkgs";
    # };
    #
    # caelestia-shell = {
    #   url = "github:caelestia-dots/shell";
    #   inputs.nixpkgs.follows = "nixpkgs";
    # };

    # Bookokrat 
    bookokrat = {
      url = "github:bugzmanov/bookokrat";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # quickshell = {
    #   url = "git+https://git.outfoxxed.me/outfoxxed/quickshell";
    #   inputs.nixpkgs.follows = "nixpkgs";
    # };

    # Minecraft Server
    # nix-minecraft = {
    #   url = "github:Infinidoge/nix-minecraft";
    # };

    # Loaf GUI File Explorer
    loaf.url = "github:m-uvex/loaf-fm";

    # Mandible
    mandible.url = "github:AS-FOSS/mandible";

    # Television
    # television = {
    #   url = "github:alexpasmantier/television";
    #   # inputs.nixpkgs.follows = "nixpkgs";
    # };

  };

  outputs = 
    inputs@{ 
      nixpkgs,
			nix-darwin, 
			home-manager,
			nix-cachyos-kernel,
      hyprland, 
      hyprgrass, 
			nixvim,
			matugen,
			sops-nix,
			calmSDDM,
			terminal-rain,
      tuido,
			spicetify-nix,
			zen-browser,
			firefox-addons, 
      bookokrat,
      loaf, 
      mandible,
			... 
    }: 
    let 
      user = "delta";

      commonHmModules = [
        nixvim.homeModules.nixvim
        spicetify-nix.homeManagerModules.spicetify
        # hyprland.homeManagerModules.default
      ];

      commonNixOSModules = [
        nixvim.nixosModules.nixvim
        matugen.nixosModules.default
        sops-nix.nixosModules.sops
        calmSDDM.nixosModules.default 
        # hyprland.nixosModules.default
      ];

      commonDarwinModules = [
        sops-nix.darwinModules.sops
        nixvim.nixDarwinModules.nixvim
      ];

      mkHost = 
        {
          hostName, 
          hostHomeDir ? hostName, 
          system, 
          isDarwin ? false, 
          isLaptop ? false, 
          extraSystemModules ? [ ],
          extraHmModules ? [ ],
        }:
        let 
          systemFn = if isDarwin then nix-darwin.lib.darwinSystem else nixpkgs.lib.nixosSystem;
          hmModule = if isDarwin then home-manager.darwinModules.home-manager else home-manager.nixosModules.home-manager;
        in
        systemFn {
          inherit system ;
          specialArgs = { 
            inherit inputs isLaptop isDarwin; 
            machine = hostName;
          };

          modules = [
            (./Machines + "/${hostHomeDir}/configuration.nix")
            { nixpkgs.config.allowUnfree = true; }
          ]
          ++ (if isDarwin then commonDarwinModules else commonNixOSModules)
          ++ extraSystemModules
          ++ [
            hmModule
            (
              { config, lib, ... }:
              {
                home-manager = {
                  useUserPackages = true;
                  useGlobalPkgs = true;
                  backupFileExtension = "backup";
                  overwriteBackup = true;
                  extraSpecialArgs = {
                    inherit inputs isLaptop isDarwin;
                    machine = hostName;
                    githubTokenPath = config.sops.secrets.github_token.path;
                  };
                  users = {
                    ${user}.imports = commonHmModules ++ extraHmModules ++ [
                      # ./Home/home.nix
                      (if isDarwin then ./Home/darwin-home.nix else ./Home/home.nix)
                    ];
                  # } 
                    #// lib.optionalAttrs isDarwin {
                    # test.imports = [ ./MARI/mari-home.nix ];
                  };
                  # (if isDarwin then users.test.imports = [ ./MARI/mari-home.nix ] else null)
                  # users.test.imports = [ ./MARI/mari-home.nix ];
                  # users.test.isNoramlUser = true;
                  # users.test.group = "MARI";
                };   
              }
            )
          ];
        };
    in
    {
      nixosConfigurations = {
        phi = mkHost {
          hostName = "phi";
          hostHomeDir = "Phi";
          system = "x86_64-linux";
          isLaptop = true;
        };
        nu = mkHost {
          hostName = "nu";
          hostHomeDir = "Nu";
          system = "x86_64-linux";
        };
      };
      darwinConfigurations = {
        mu = mkHost {
          hostName = "mu";
          hostHomeDir = "Mu";
          system = "aarch64-darwin";
          isDarwin = true;
        };
      };
    };
}
#   {
#     nixosConfigurations = {
#       phi = nixpkgs.lib.nixosSystem {
#         specialArgs = {
#           inherit inputs ;
#         };
#         system = "x86_64-linux";
#
#         modules = [
#           # Local
#           ./Machines/Phi/configuration.nix
#           { nixpkgs.config.allowUnfree = true; }
#
#           # Remote
#           nixvim.nixosModules.nixvim
#           matugen.nixosModules.default
#           sops-nix.nixosModules.sops
#           calmSDDM.nixosModules.default 
#           home-manager.nixosModules.home-manager
#           ({ config, ... }: {
#             home-manager = {
#               # useGlobalPkgs = true;
#               useUserPackages = true;
#               useGlobalPkgs = true;
#               backupFileExtension = "backup";
#               overwriteBackup = true;
#               extraSpecialArgs = {
#                 inherit inputs;
#                 machine = "phi";
#                 isLaptop = true;
#                 githubTokenPath = config.sops.secrets.github_token.path;
#               };
#               users = {
#                 delta = {
#                   imports = [
#                     # Local
#                     ./Home/home.nix
#
#                     # Remote
#                     # stylix.homeModules.stylix
#                     nixvim.homeModules.nixvim
#                     spicetify-nix.homeManagerModules.spicetify
#                     # sops-nix.homeManagerModules.sops
#                   ];
#                 };
#               };
#             };
#           })
#         ];
#       };
#       nu = nixpkgs.lib.nixosSystem {
#         specialArgs = {
#           inherit inputs ;
#         };
#         system = "x86_64-linux";
#
#         modules = [
#           # Local
#           ./Machines/Nu/configuration.nix
#           { nixpkgs.config.allowUnfree = true; }
#
#           # Remote
#           nixvim.nixosModules.nixvim
#           matugen.nixosModules.default
#           sops-nix.nixosModules.sops
#           calmSDDM.nixosModules.default 
#           home-manager.nixosModules.home-manager
#           ({ config, ... }: {
#             home-manager = {
#               # useGlobalPkgs = true;
#               useUserPackages = true;
#               useGlobalPkgs = true;
#               backupFileExtension = "backup";
#               overwriteBackup = true;
#               extraSpecialArgs = {
#                 inherit inputs;
#                 machine = "nu";
#                 isLaptop = false;
#                 githubTokenPath = config.sops.secrets.github_token.path;
#               };
#               users = {
#                 delta = {
#                   imports = [
#                     # Local
#                     ./Home/home.nix
#
#                     # Remote
#                     # stylix.homeModules.stylix
#                     nixvim.homeModules.nixvim
#                     spicetify-nix.homeManagerModules.spicetify
#                     # sops-nix.homeManagerModules.sops
#                   ];
#                 };
#               };
#             };
#           })
#         ];
#       };
#     };
#   };
# }
