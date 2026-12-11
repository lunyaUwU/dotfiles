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
    # "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAICjendyGMtskVQKga3Q5ms+/9oXYMM9v/jpMl+zn1Vj0 luna@bar"
    "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIKbZj0wcX4CcB1cInFt8i/mqwwqA3Ihn4k/qJvV683rk pixel6"
    #"ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIHoEAFZOboC+PC30PlXvv68wQM7vqeMTuES0UPcLgk2I luna@twinkpad"
    #"ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIDZCDFOECOQw378u5+AIgiYhgIybZ188KBnZTeS9vPnk luna@awoo"
    #"ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAINrpvzwd/AcoYyLNTwP8ht6crNoW9dEQph3JB8jSh5ce luna@Lunas-MacBook-Air.local"
    "ecdsa-sha2-nistp256 AAAAE2VjZHNhLXNoYTItbmlzdHAyNTYAAAAIbmlzdHAyNTYAAABBBBaT1FmJUQp6ui6HXuaywsY1ys2ZTdlC9hVEHrZRxDgeGi3LdHI5fBEmc5eWDaDs8uXN6JsGh0QLlBN7q7dNrJM= YubiKey #15418926 PIV Slot 9a" 
    "ecdsa-sha2-nistp256 AAAAE2VjZHNhLXNoYTItbmlzdHAyNTYAAAAIbmlzdHAyNTYAAABBBERuuOz+L4TxTpKAG5sGZ1b5Qk4QOUoMdKQNQYWknwA5vaPEpy/KtmLEL+TjTpsvrKj8QEt9G4XUabMoj0qi3Lo= YubiKey #24599693 PIV Slot 9a"
    ];
  };
  security.pam.rssh = {
    enable = true;
    settings = {
      auth_key_file = "/etc/ssh/authorized_keys.d/$ruser";
    };
  };

  # Enable on specific PAM services via security.pam.services.<name>.rssh
  security.pam.services.sudo.rssh = true;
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
