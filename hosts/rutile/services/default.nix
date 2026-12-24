{...}:

{
  imports = [
    ../../common/optional/nginx.nix

    ./radicale.nix
    ./git-server.nix
    ./taskchampion-sync.nix
  ];
}
