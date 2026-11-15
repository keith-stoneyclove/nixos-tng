{ config, lib, pkgs, ... }:

{

  environment.systemPackages = with pkgs; [
    frigate
  ];

  services.frigate = {
    enable = true;
    hostname = "nvr.stoneyclove.net";
    settings = {
      cameras."test1" = {
        ffmpeg.inputs = [ {
          path = "rtsp://192.168.2.201:554";
          input_args = "present-rtsp-restream";
          roles = [ "record" ];
       } ]; 
      };
    };
  };

    
}
