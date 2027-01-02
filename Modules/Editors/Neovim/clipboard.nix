
{ pkgs, lib, ... }:

{
  clipboard = {
    register = "unnamedplus";
    providers = lib.mkMerge [
      (lib.mkIf pkgs.stdenv.hostPlatform.isDarwin {
        pbcopy.enable = true;
      })
      (lib.mkIf pkgs.stdenv.hostPlatform.isLinux {
        wl-copy.enable = true;
      })
    ];
  }; 
}
