{
  config,
  pkgs,
  ...
}:

{
  imports = [
    ./proxy.nix
  ];

  environment.systemPackages = with pkgs; [
    protonmail-bridge
    pass
    gnupg
  ];

  # Allow user services to start at boot and stay running after logout
  users.users.keith.linger = true;

  # Define the headless background service
  systemd.user.services.protonmail-bridge = {
    description = "Proton Mail Bridge (Headless)";
    after = [ "network-online.target" ];
    wants = [ "network-online.target" ];
    wantedBy = [ "default.target" ];

    path = [
      pkgs.pass
      pkgs.gnupg
      pkgs.protonmail-bridge
    ];

    serviceConfig = {
      Restart = "always";
      RestartSec = "15s";
      ExecStart = "${pkgs.protonmail-bridge}/bin/protonmail-bridge --noninteractive --no-window --log-level info";
    };
  };
}
