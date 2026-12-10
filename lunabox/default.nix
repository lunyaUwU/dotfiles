{pkgs,...}:

{
  imports = [
    ./hardware-configuration.nix
    ./vaultwarden.nix
    ./xonotic.nix
#    ./jitsy.nix 
#    ./akkoma.nix
#    ./akkoma-conf.nix
    ./nginx.nix
    ./sops.nix
    ./postgres.nix
    ./mail.nix
#   ./jellyfin.nix
#    ./gotosocial.nix
    ./keycloak.nix
    ./nextcloud.nix
    ./grafana.nix
    ./radicale.nix
    ./starla.nix
   # ./authentik.nix
  ];
  system.stateVersion = "25.05";  
  nix.settings.experimental-features = [ "nix-command" "flakes" ];
  nix.settings.download-buffer-size = 524288000;
  users.users.luna = {
    isNormalUser  = true;
    home  = "/home/luna";
    description  = "luna";
    extraGroups  = [ "wheel" "networkmanager" "docker"];
    openssh.authorizedKeys.keys  = [
    "sk-ssh-ed25519@openssh.com AAAAGnNrLXNzaC1lZDI1NTE5QG9wZW5zc2guY29tAAAAIO6EVg57iudQkGGEHcAyat7jrjz7ys4uINudX+4em9VqAAAABHNzaDo= luna@yubikey1"
    "sk-ssh-ed25519@openssh.com AAAAGnNrLXNzaC1lZDI1NTE5QG9wZW5zc2guY29tAAAAII3OR6G9Q6HZ1PhiYpgqlOcg38M7S9lnfkD30Yj5aPmUAAAABHNzaDo= luna@yubikey2"
    # "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAICjendyGMtskVQKga3Q5ms+/9oXYMM9v/jpMl+zn1Vj0 luna@bar"
    "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIKbZj0wcX4CcB1cInFt8i/mqwwqA3Ihn4k/qJvV683rk pixel6"
    #"ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIHoEAFZOboC+PC30PlXvv68wQM7vqeMTuES0UPcLgk2I luna@twinkpad"
    #"ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIDZCDFOECOQw378u5+AIgiYhgIybZ188KBnZTeS9vPnk luna@awoo"
    #"ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAINrpvzwd/AcoYyLNTwP8ht6crNoW9dEQph3JB8jSh5ce luna@Lunas-MacBook-Air.local"
    
    ];
  };
  services.unbound = {
    enable = true;
    resolveLocalQueries = true;
    enableRootTrustAnchor = true; # true by default, keep enabled for DNSSEC
  };
  services.qemuGuest.enable = true;
  documentation.doc.enable = false;
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  services.openssh = {
  enable = true;
    ports = [ 22 ];
    settings = {
      #PasswordAuthentication = true;
      AllowUsers = null; # Allows all users by default. Can be [ "user1" "user2" ]
      UseDns = true;
      X11Forwarding = false;
      PasswordAuthentication = false;
      KbdInteractiveAuthentication = false;
      PermitRootLogin = "prohibit-password"; # "yes", "without-password", "prohibit-password", "forced-commands-only", "no"
    };
  };
  environment.systemPackages = with pkgs;[
    git
    vim
    tmux
    dotnet-aspnetcore_9
    dotnet-aspnetcore_10
    bash
    coreutils
    python311
  ];

  virtualisation.docker.rootless = { 
    enable = true;
    setSocketVariable = true;
  };
  networking.firewall = {
    enable = true;
    allowedTCPPorts = [ 80 443 25565 ];
    allowedUDPPorts = [25565];
  };
  nixpkgs.config.permittedInsecurePackages = [
    "jitsi-meet-1.0.8043"
  ];
  networking.interfaces.enp7s0 = {
    ipv6.addresses = [
      {
        address = "2a0a:4cc0:c0:71c6::1"; 
        prefixLength = 64;               
      }
    ];
  };

  networking.defaultGateway6 = {
    address = "fe80::1";      
    interface = "enp7s0";  
  };
  nixpkgs.config.allowUnfree = true;
 }
