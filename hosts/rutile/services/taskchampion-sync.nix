{pkgs, ...}:
{
  services.taskchampion-sync-server = {
    enable = true; 
    host = "0.0.0.0";
    openFirewall = true;
    dataDir = "/var/lib/taskchampion-sync-server";
    dynamicUser = true;
    group = "taskchampion";
    user = "taskchampion";
    package = pkgs.taskchampion-sync-server;
    port = 10222;
    allowClientIds = [
      "c6ae4f14-498b-49bb-a2b6-e5dfdccc0b21"
    ];
  };
}
