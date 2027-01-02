
>[!TODO]
- [ ] Switch to Nushell 
    - [ ] fish.nix -> nu.nix 
    - [ ] Fix all modules that reference fish 
        - [ ] users.nix 
        - [ ] Terminal/default.nix 
        - [ ] television.nix 
        - [ ] yazi.nix 
        - [ ] kitty.nix 
        - [ ] fastfetch.nix 
        - [ ] navi.nix 
        - [ ] starship.nix 
        - [ ] NixOS/programs.nix
        - [ ] Utilities/direnv.nix
- [ ] Hyprland
    - [ ] Fix Hyprland keybinds 
        - [ ] Submaps for related binds 
        - [ ] Add description for each 
        - [ ] Add touchpad/touchscreen gestures 
    - [ ] Pick between "drift" and "candy" vibes
- [ ] Kitty 
    - [ ] Plugins 
        - [ ] Kitty-scrollback.nvim: https://github.com/mikesmithgh/kitty-scrollback.nvim
    - [ ] Workspaces 
        - [ ] Change keybind for pi agent chat workspace
        - [x] Fix music one (remove Cava pane, narrow empty pane)
        - [x] Git - narrow left side with git graph, right side with lazy git (in current directory)
- [ ] Music
    - [ ] Download music library
    - [ ] Remove spotify
- [ ] Neovim 
    - [x] Fix random `h` in Snacks explorers (it was because hidden files were visible)
    - [ ] Trim some plugins 
- [ ] Add/build a keybind cheatsheet TUI
    - Check out https://github.com/harbefas/keybinds-tui and https://github.com/Achno/gocheat

# More TUIs & Such:
- [x] Terminal-browser: https://github.com/zenbu-labs/terminal-browser
- Vortix // justray (VPN)
- atuin
- distrobox 
- dust 
- axel 
- hyperfine
- ttl 
- whosthere
- ec (easy-conflict)
- keifu (trasta298)
- fabric (AI thing)
- bottom (?)
- Nullclaw 
- cognee 
- sesh 
- gitlogue 
- fsel / tui-picker - tuistore 
- lean-tui (tui for Lean)
- jotter: Jupyter Notebooks
- tincan: P2P voice and text chat 

# TUIs not in nixpkgs - add to nixpkgs myself?
- tennis: tabular data 
- rulc: graphing calculator 
- clavirio: touch typing tutor 
- sauva: unicode previewer
- rwx: file permissions 
- papr: tui version of zoterro 
- panix: nix deployment tool 
- late.sh: dev clubhouse
- xytz/yt-x: browse and download youtube 
- keyward: ssh audit and management 
- herald: email client 
- flow: network activity monitor 
- clin: obsidian but tui 
- ytm-player: youtube music player
- keyb: keybind manager 
- wikid: wikipedia 
- graf: obsidian graph 
- tsuzuri: notes, calendar, etc. 


# More To Do 
- [x] Hypridle & Hyprlock 
- [ ] ReGreeted replacement for SDDM 
- [x] Matugen colors for Neovim 
- [ ] Wlogout with Quickshell menu for session management
- [ ] Create templates and apply color palette from wallpaper for: 
    - [x] Hyprland
    - [x] Kitty 
    - [x] Neovim 
    - [x] Quickshell 
    - [x] Zen Browser 
    - [x] Vesktop 
    - [~] Spicetify 
    - [x] All the TUIs 
        - yazi, rmpc, television/fzf, bat, tealdeer/tldr, bottom/btop, etc. 


- [X] Migrate Hyprland to Lua config 
    - [X] Finish Hyprland Config 
- [ ] Configure Apps:
    - [ ] Spicetify
    - [x] Vesktop 
    - [x] Zen Browser
    - [ ] Steam 
    - [ ] Lutris
- [ ] Other things to do 
    - [ ] Declarative VM's 
    - [ ] Declarative MC servers 
    - [ ] Git server (Personal)
- [ ] Finish Neovim Config 
    - [ ] Remove snacks indent line for markdown files
    - [ ] Snacks ecosystem
    - [ ] Set up neorg for notes 
        - [ ] Full obsidian replacement (with graph view?)
        - [ ] Organize notes vault
    - [ ] Fix inline math for markdown & neorg notes
    - [X] LaTeX workflow
    - [X] Typst workflow
    - [ ] Data Science workflow
        - [ ] R, Python, Julia 
        - [ ] Jupyter Notebooks 
        - [ ] R environment (like RStudio/Positron)
- [ ] Terminal Config
    - [x] Kitty
    - [x] Starship
    - [ ] Fish + Nushell 
    - [ ] CLIs 
- [ ] Make ISO to install full config on Laptop
    - [ ] Push all repo changes and such 
    - [ ] Make machine config for laptop 
- [ ] Make Nix module to export keybinds from all apps/programs to a single file 
    - [ ] Make Quickshell togglable window to display all keybinds
        - [ ] Formatted by App/Program, then Headings (and subheadings?)

# Eclipsea (Dendritic Nix Configuration)

- [ ] Read/Learn
    - [ ] Nix Language/Manual
    - [ ] NixOS vs Home-Manager
    - [ ] Nixpkgs module system
    - [ ] The `deferredModule` type
    - [ ] Derivations
    - [ ] Flake-parts
    - [ ] Dendritic Pattern

2. Restructure flake
    - [ ] Dendritic Pattern: flake-parts, ...
    - [ ] Modular & submodular
    - [ ] Make module & submodule components optional
    - [ ] Keep major components on nixpkgs-stable for stability
        - [ ] Hyprland, Quickshell/Noctalia-qs
3. Configure flake for all machines
    - [ ] single user
    - [ ] system, security, services, options, etc.
    - [ ] CachyOS-Zen kernel, zram, quiet boot, ...
4. Sops-Nix/Security/Encryption stuff
    - [ ] Networking
        - [ ] ssh, tailscale/headscale, caddy, sunshine/moonlight, 
    - [ ] Make git repo
5. Clean up wallpapers repo
    - [ ] Add to flake as module? 
    - [ ] Make the repo a flake that I can import to my flake config??
6. Hyprland
    - [ ] Normal, Special, & Zen workspaces
    - [ ] Caelestia inspired dotfiles
        - [ ] More animated, more 'dark frosted glass' look
7. Theming
    - [ ] Matugen, GTK, ...
    - [ ] Sweet Rainbow icons/folders/cursors
    - [ ] Nerd font
8. Quickshell
    - [ ] Caelestia with some add ons from Noctalia and such
9. Terminal
    - [ ] CLIs
    - [ ] Editors
10. Productivity
11. Browsers
12. Misc. 
13. Gaming
14. Server & Remote operations/deployments with Nomad
    - [ ] Forgejo, Minecraft


