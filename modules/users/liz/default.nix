{ config, pkgs, ...}:

{ 

  age.secrets.liz_password = {
    file = ../../secrets/users/liz.password.age;
  };

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users.liz = {
    isNormalUser = true;
    description = "Liz Johnson";
    hashedPasswordFile = config.age.secrets.liz_password.path;
    extraGroups = [ "networkmanager" "video" ];
    
#    openssh.authorizedKeys.keys = [
#    ];
    
    packages = with pkgs; [
      zoom-us
    ];
  };

}
