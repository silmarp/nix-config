{ pkgs, ... }:

{
  programs.rbw = {
    enable = true;
    package = pkgs.rbw; 
    settings = {
      email = "silmarjr2@gmail.com";
      pinentry = pkgs.pinentry-gnome3;
      lock_timeout = 1800;
    };
  };
}
