{pkgs, config, ...}:

{
  sops.secrets.taskwarrior-secret = {
    sopsFile = ../secrets.yaml;
  };

  sops.templates."taskwarrior-encryption-secret" = {
    content = ''
      sync.encryption_secret=${config.sops.placeholder.taskwarrior-secret}
    '';
  };

  home.shellAliases = {
    t = "task";
    tt = "task +today";
  };

  programs.taskwarrior = {
    enable = true;
    package = pkgs.taskwarrior3;
    config = {
      context.visio.read="+work +visio";
      context.visio.write="+work +visio";
      context.personal.read="+personal";
      context.personal.write="+personal";
      context.fun.read="+fun";
      context.fun.write="+fun";
      # TODO use a internal domain
      sync.server.url = "http://rutile:10222";
      sync.server.client_id = "c6ae4f14-498b-49bb-a2b6-e5dfdccc0b21";
      sync.encryption_secret = config.sops.secrets.taskwarrior-secret;
    };
    extraConfig = ''
      include ${config.sops.templates."taskwarrior-encryption-secret".path}  
    '';
  };
}

