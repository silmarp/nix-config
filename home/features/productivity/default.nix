{ pkgs, ... }:

{
  imports = [
    ./zk.nix
    ./rbw.nix
    ./syncthing.nix
    ./taskwarrior.nix
  ];
}
