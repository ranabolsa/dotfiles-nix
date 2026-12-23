# Edit this configuration file to define what should be installed on
# your system. Help is available in the configuration.nix(5) man page, on
# https://search.nixos.org/options and in the NixOS manual (`nixos-help`).

{ config, lib, pkgs, ... }:

{
  # Creo que esto sirve para modularizar la conf
  imports = [
      /etc/nixos/hardware-configuration.nix
      /etc/nixos/gaming.nix
  ];

  # Use the systemd-boot EFI boot loader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  # Hostname
  networking.hostName = "chili";

  # Enable networking (no sé lo que es)
  networking.networkmanager.enable = true;

  # Zona horaria
  time.timeZone = "Europe/Madrid";

  # Select internationalisation properties (cosas importantes)
  i18n.defaultLocale = "es_ES.UTF-8";

  i18n.extraLocaleSettings = {
    LC_ADDRESS = "es_ES.UTF-8";
    LC_IDENTIFICATION = "es_ES.UTF-8";
    LC_MEASUREMENT = "es_ES.UTF-8";
    LC_MONETARY = "es_ES.UTF-8";
    LC_NAME = "es_ES.UTF-8";
    LC_NUMERIC = "es_ES.UTF-8";
    LC_PAPER = "es_ES.UTF-8";
    LC_TELEPHONE = "es_ES.UTF-8";
    LC_TIME = "es_ES.UTF-8";
  };

  # Idioma del teclado en X11
  services.xserver.xkb = {
    layout = "es";
    variant = "";
  };

  # Idioma del teclado de la consola
  console.keyMap = "es";

  # Usuarios
  users.users."proplayer" = {
    isNormalUser = true;
    description = "David MP";
    extraGroups = [ "networkmanager" "wheel" ];
    packages = with pkgs; [];
  };

  # Aliases
  environment.shellAliases = {
    nconf = "sudo nano /etc/nixos/configuration.nix";
    nrswitch = "sudo nixos-rebuild switch";
  };

  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;

  # Paquetes :D
  environment.systemPackages = [
    # Editores de texto
    pkgs.vim
    pkgs.vscodium

    # Simuladores de terminal
    pkgs.kitty

    # Exploradores de archivos
    pkgs.yazi

    # Lanzadores de archivos
    pkgs.fuzzel

    # Barra de tareas
    pkgs.waybar

    # Fondo de pantalla
    pkgs.hyprpaper

    # Notificaciones
    pkgs.dunst
    pkgs.libnotify

    # No lo sé :c
    pkgs.wget

    # Git stuff
    pkgs.git
    pkgs.stow

    # Pa compilar
    pkgs.gcc
    pkgs.gnumake

    # Fastfetch (duh)
    pkgs.fastfetch

    # Godot(!!!)
    pkgs.godot

    # Digital
    pkgs.digital

    # Discordo?
    pkgs.discordo

    # Greeter
    pkgs.ly
  ];

  # Greeter
  services.displayManager.ly = {
    enable = true;
    settings = {
      animate = true;
      bigclock = true;
    };
  };

  # Fuentes
  fonts.packages = [
    pkgs.font-awesome
    pkgs.nerd-fonts.jetbrains-mono
    pkgs.nerd-fonts.symbols-only
  ];

  # Hyprland
  programs.hyprland = {
    enable = true; 
  };

  # Firefox
  programs.firefox = {
    enable = true;
  };

  # Aún no sé lo que hace esto de abajo (ToT)
  # Some programs need SUID wrappers, can be configured further or are
  # started in user sessions.
  # programs.mtr.enable = true;
  # programs.gnupg.agent = {
  #   enable = true;
  #   enableSSHSupport = true;
  # };

  # List services that you want to enable:

  # Enable the OpenSSH daemon.
  # services.openssh.enable = true;

  # Open ports in the firewall.
  # networking.firewall.allowedTCPPorts = [ ... ];
  # networking.firewall.allowedUDPPorts = [ ... ];
  # Or disable the firewall altogether.
  # networking.firewall.enable = false;

  # Copy the NixOS configuration file and link it from the resulting system
  # (/run/current-system/configuration.nix). This is useful in case you
  # accidentally delete configuration.nix.
  # system.copySystemConfiguration = true;

  # This option defines the first version of NixOS you have installed on this particular machine,
  # and is used to maintain compatibility with application data (e.g. databases) created on older NixOS versions.
  #
  # Most users should NEVER change this value after the initial install, for any reason,
  # even if you've upgraded your system to a new NixOS release.
  #
  # This value does NOT affect the Nixpkgs version your packages and OS are pulled from,
  # so changing it will NOT upgrade your system - see https://nixos.org/manual/nixos/stable/#sec-upgrading for how
  # to actually do that.
  #
  # This value being lower than the current NixOS release does NOT mean your system is
  # out of date, out of support, or vulnerable.
  #
  # Do NOT change this value unless you have manually inspected all the changes it would make to your configuration,
  # and migrated your data accordingly.
  #
  # For more information, see `man configuration.nix` or https://nixos.org/manual/nixos/stable/options#opt-system.stateVersion .
  system.stateVersion = "26.11"; # Did you read the comment?
}
