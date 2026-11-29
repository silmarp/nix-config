{ config, pkgs, ... }:

{
  # Home Manager needs a bit of information about you and the
  # paths it should manage.
  imports = [ 
    ./global

    ./features/helix

    # ./features/desktop/hyprland
    ./features/desktop/mango

    ./features/games

    ./features/productivity

    ./features/cli
  ];

wallpaper = builtins.fetchurl {
  url = "https://i.stack.imgur.com/cmoDG.jpg";
  sha256 = "0f701igjzh8593if7z0hzx1aj7cy0c9i0vscs1pdcp16ibp2vy14";
};

  home.packages = with pkgs; [
      #nodePackages.bash-language-server

      feh # image viewer TODO make separate config
      bitwarden-desktop
      tor-browser

      thunderbird

      oci-cli
      salinha
  ];
}
