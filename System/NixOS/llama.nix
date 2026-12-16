
{ pkgs, lib, ... }:

{
  environment.systemPackages = with pkgs; [
    llama-cpp
    nodejs_22
  ];

  system.llama-cpp = {
    enable = true;
    package = pkgs.llama-cpp;
    settings = {
      host = "127.0.0.1";
      port = 8080;
      models-dir = "/var/lib/llama-models";
      models-max = 1;
      ctx-size = 16384;
      flash-attn = "on";
      cache-type-k = "q8_0";
      cache-type-v = "q8_0";
      threads = 6;
      mlock = false;
    };
  };

  systemd = {
    services.llama-cpp = {
      wantedBy = lib.mkForce [ ];
    };
    tmpfiles.rules = [
      "d /var/lib/llama-models 0755 llama-cpp llama-cpp -"
    ];
  };
}
