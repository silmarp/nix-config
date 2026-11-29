{ inputs, pkgs, lib, config, ... }:
let
  xdg-desktop-portal-wlr = pkgs.xdg-desktop-portal-wlr.overrideAttrs {
    postInstall = ''
        wrapProgram $out/libexec/xdg-desktop-portal-wlr --prefix PATH ":" ${
          lib.makeBinPath [
            pkgs.bash
            pkgs.grim
            pkgs.slurp
            pkgs.rofi
          ]
        }
      '';
  };
  # TODO improve this script
  screenshot = pkgs.writeScriptBin "screenshot" "${lib.getExe pkgs.grim} -o $(${lib.getBin inputs.mangowm.packages.${pkgs.stdenv.hostPlatform.system}.default}/bin/mmsg get all-monitors | ${lib.getExe pkgs.jq} -r '.monitors.[] | select( .active == true ).name') - | ${lib.getBin pkgs.wl-clipboard}/bin/wl-copy";

in{
  imports = [
    inputs.mangowm.hmModules.mango
    inputs.mangowm.legacyPackages.x86_64-linux

    ../common
    ../common/hyprpaper.nix
    ../common/waylandWM/default.nix

  ];

  xdg.portal = {
    enable = true;
    config = {
      common.default = "wlr";
    };
    # xdgOpenUsePortal = true;
    extraPortals = [
      xdg-desktop-portal-wlr
    ];
  };

  wayland.windowManager.mango = {
    enable = true;

    # Temporary for testing configuration without a full rebuild
    # TODO remove this
    extraConfig = ''
      source=~/.config/mango/dinamic.conf
    '';

    settings = {
      bind = [
        # Spawn and kill
        "SUPER,Q,killclient"

        "SUPER,Return,spawn,${lib.getExe pkgs.kitty}"
        "SUPER,d,spawn,${lib.getExe pkgs.rofi} -show drun"
        "SUPER,m,spawn,${lib.getExe pkgs.kitty} -e ${lib.getExe pkgs.yazi}"

        # Movement
        "SUPER,left,focusdir,left"
        "SUPER,right,focusdir,right"
        "SUPER,up,focusdir,up"
        "SUPER,down,focusdir,down"

        "SUPER,h,focusdir,left"
        "SUPER,l,focusdir,right"
        "SUPER,k,focusdir,up"
        "SUPER,j,focusdir,down"

        # Tags
        "SUPER,1,view,1"
        "SUPER,2,view,2"
        "SUPER,3,view,3"
        "SUPER,4,view,4"
        "SUPER,5,view,5"
        "SUPER,6,view,6"
        "SUPER,7,view,7"
        "SUPER,8,view,8"
        "SUPER,9,view,9"
        "SUPER,0,view,0"

        "SUPER+SHIFT,1,tag,1"
        "SUPER+SHIFT,2,tag,2"
        "SUPER+SHIFT,3,tag,3"
        "SUPER+SHIFT,4,tag,4"
        "SUPER+SHIFT,5,tag,5"
        "SUPER+SHIFT,6,tag,6"
        "SUPER+SHIFT,7,tag,7"
        "SUPER+SHIFT,8,tag,8"
        "SUPER+SHIFT,9,tag,9"
        "SUPER+SHIFT,0,tag,0"

        # Move window direction
        "SUPER+SHIFT,left,exchange_client,left"
        "SUPER+SHIFT,right,exchange_client,right"
        "SUPER+SHIFT,up,exchange_client,up"
        "SUPER+SHIFT,down,exchange_client,down"
        "SUPER+SHIFT,h,exchange_client,left"
        "SUPER+SHIFT,l,exchange_client,right"
        "SUPER+SHIFT,k,exchange_client,up"
        "SUPER+SHIFT,j,exchange_client,down"

        # Move window to monitor
        "SUPER+CTRL+SHIFT,h,tagmon,left"
        "SUPER+CTRL+SHIFT,l,tagmon,right"

        # Monitor focus
        "SUPER+CTRL,h,focusmon,left"
        "SUPER+CTRL,l,focusmon,right"

        "NONE,Print,spawn_shell,${lib.getExe pkgs.grim} -g \"$(${lib.getExe pkgs.slurp})\" - | ${lib.getBin pkgs.wl-clipboard}/bin/wl-copy"
        "Shift,Print,spawn_shell,${lib.getExe screenshot}"

        # Fullscreen
        "SUPER+SHIFT,f,togglefullscreen,down"
      ];

      xkb_rules_layout="br";
      device_rule = [
        "name:squalius-cephalus-silakka54,kb_layout:br"
      ];

      border_px = 4;
      gap_inner_horizontal	= 5;
      gap_inner_vertical	  = 5;
      gap_outer_horizontal	= 5;
      gap_outer_vertical    = 5;
    };

    autostart_sh = ''
      ${lib.getExe pkgs.swaybg} -m fill -i  ${config.wallpaper} &
    '';

    systemd = {
      enable = true;

      xdgAutostart = true;

      extraCommands = [
        "systemctl --user reset-failed"
        "systemctl --user start mango-session.target"
      ];

      variables = [
        "DISPLAY"
        "WAYLAND_DISPLAY"
        "XDG_CURRENT_DESKTOP"
        "XDG_SESSION_TYPE"
        "NIXOS_OZONE_WL"
        "XCURSOR_THEME"
        "XCURSOR_SIZE"
      ];
    };
  };
}
