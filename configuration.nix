# Edit this configuration file to define what should be installed on
# your system.  Help is available in the configuration.nix(5) man page
# and in the NixOS manual (accessible by running ‘nixos-help’).

{ lib, config, pkgs, desktopEnv ? "xfce", ... }:

{
  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
      ./modules/desktop_environment/${desktopEnv}.nix
    ];

  # Bootloader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.kernelPackages = pkgs.linuxPackages_zen;


  networking.hostName = "nixos"; # Define your hostname.
  # networking.wireless.enable = true;  # Enables wireless support via wpa_supplicant.

  # Configure network proxy if necessary
  # networking.proxy.default = "http://user:password@proxy:port/";
  # networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

  # Enable networking
  networking.networkmanager.enable = true;

  # Set your time zone.
  time.timeZone = "Europe/Moscow";

  # Select internationalisation properties.
  i18n.defaultLocale = "en_US.UTF-8";

  i18n.extraLocaleSettings = {
    LC_ADDRESS = "ru_RU.UTF-8";
    LC_IDENTIFICATION = "ru_RU.UTF-8";
    LC_MEASUREMENT = "ru_RU.UTF-8";
    LC_MONETARY = "ru_RU.UTF-8";
    LC_NAME = "ru_RU.UTF-8";
    LC_NUMERIC = "ru_RU.UTF-8";
    LC_PAPER = "ru_RU.UTF-8";
    LC_TELEPHONE = "ru_RU.UTF-8";
    LC_TIME = "ru_RU.UTF-8";
  };

  # services.ollama = {
  #   enable = true;
  #   package = pkgs.ollama-cuda;
  # };
  # security.polkit.enable = true; # for sway
  # security.wrappers.pkexec.enable = false;
  services.udisks2.enable = true;
  # programs.sway = {
  #   enable = true;
  #   wrapperFeatures.gtk = true;
  # };
  # services.greetd = {
  #   enable = true;
  #   settings = {
  #     default_session = {
  #       # Use the tuigreet binary from nixpkgs
  #       command = "${pkgs.greetd.tuigreet}/bin/tuigreet --time --cmd 'sway --unsupported-gpu'";
  #       user = "greeter";  # the user greetd runs as for greeter
  #     };
  #   };
  # };

  # services.displayManager.enable = true;
  # services.displayManager.dms-greeter.enable = true;
  # programs.niri.enable = true;
  # services.displayManager.dms-greeter.compositor.name = "niri";
  # services.displayManager.dms-greeter.logs.save = true;

  # Enable CUPS to print documents.
  services.printing.enable = true;

  services.power-profiles-daemon.enable = true;
  services.upower.enable = true;
  # Enable sound with pipewire.
  services.pulseaudio.enable = false;
  hardware.enableAllFirmware = false;
  # # Enable OpenGL
  hardware.graphics = {
    enable = true;
    enable32Bit = true;
    extraPackages = with pkgs; [
      vulkan-loader
      vulkan-validation-layers
      vulkan-extension-layer
    ];
  };

  services.speechd.enable = false;
  boot.plymouth = {
    enable = true;
    theme = "bgrt";
    logo = "${pkgs.nixos-icons}/share/icons/hicolor/128x128/apps/nix-snowflake.png";
    font = "${pkgs.nerd-fonts.hack}/share/fonts/truetype/NerdFonts/Hack/HackNerdFont-Regular.ttf";
  };
  boot.kernelParams = [ "nvidia-drm.modeset=1" "quite" "splash" ];
  services.xserver.videoDrivers = [ "nvidia" ]; # for wayland it is need too
	hardware.nvidia = {

	  # Modesetting is required.
	  modesetting.enable = true;
	  nvidiaPersistenced = true;

	  # Nvidia power management. Experimental, and can cause sleep/suspend to fail.
	  # Enable this if you have graphical corruption issues or application crashes after waking
	  # up from sleep. This fixes it by saving the entire VRAM memory to /tmp/ instead 
	  # of just the bare essentials.
	  powerManagement.enable = false;

	  # Fine-grained power management. Turns off GPU when not in use.
	  # Experimental and only works on modern Nvidia GPUs (Turing or newer).
	  powerManagement.finegrained = false;

	  # Use the NVidia open source kernel module (not to be confused with the
	  # independent third-party "nouveau" open source driver).
	  # Support is limited to the Turing and later architectures. Full list of 
	  # supported GPUs is at: 
	  # https://github.com/NVIDIA/open-gpu-kernel-modules#compatible-gpus 
	  # Only available from driver 515.43.04+
	  open = false;

	  # Enable the Nvidia settings menu,
	  # accessible via `nvidia-settings`.
	  nvidiaSettings = true;

	  # Optionally, you may need to select the appropriate driver version for your specific GPU.
	  package = config.boot.kernelPackages.nvidiaPackages.stable;

	  prime = {
	    offload = {
	      enable = true;
	      enableOffloadCmd = true;
	      offloadCmdMainProgram = "nvidia-offload";
	    };
	    # Make sure to use the correct Bus ID values for your system!
	    intelBusId =  "PCI:0@0:2:0"; # pci@0000:00:02.0
	    nvidiaBusId = "PCI:1@0:0:0"; # pci@0000:01:00.0
	    # amdgpuBusId = "PCI:54:0:0"; For AMD GPU
	  };
	};
  hardware.bluetooth.enable = true;
  services.blueman.enable = true;

  # services.flatpak.enable = true;

  security.rtkit.enable = true; # for better response for audio be high priority
  services.pipewire = {
    audio.enable = true;
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    # If you want to use JACK applications, uncomment this
    #jack.enable = true;

    # use the example session manager (no others are packaged yet so this is enabled by default,
    # no need to redefine it in your config for now)
    #media-session.enable = true;
  };

  # Enable touchpad support (enabled default in most desktopManager).
  # services.xserver.libinput.enable = true;

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users.bob = {
    isNormalUser = true;
    description = "bob";
    extraGroups = [ "networkmanager" "wheel" "video" "syncthing" "wireshark" ];
    packages = with pkgs; [
    #  thunderbird
    ];
  };

  fonts = {
    fontDir.enable = true;
    fontconfig.enable = true;
    packages = with pkgs; [
      nerd-fonts.hack
      nerd-fonts.inconsolata
      nerd-fonts.ubuntu-mono
    ];
  };

  programs.yazi = {
    enable = true;
    plugins = {
      inherit (pkgs.yaziPlugins) mount;
      inherit (pkgs.yaziPlugins) gvfs;
    };
    settings.yazi = lib.importTOML ./dot-config/yazi/yazi.toml;
    settings.keymap = lib.importTOML ./dot-config/yazi/keymap.toml;
    # initLua = ''
    #   require("gvfs"):setup {}
    # '';
  };
  # Install firefox.
  # programs.firefox.enable = true;
  # programs.java.enable = true;
  programs.wireshark = {
    enable = true;
    package = pkgs.wireshark;
    dumpcap.enable = true;
  };
  programs.steam.enable = true;
  programs.amnezia-vpn.enable = true;
  programs.amnezia-vpn.package = pkgs.amnezia-vpn.overrideAttrs (oldAttrs: {
    preConfigure =
      (oldAttrs.preConfigure or "")
      + ''
        export PROD_AGW_PUBLIC_KEY="$(printf '%s' "$PROD_AGW_PUBLIC_KEY" | sed 's/[\]n$//')"
        export DEV_AGW_PUBLIC_KEY="$(printf '%s' "$DEV_AGW_PUBLIC_KEY" | sed 's/[\]n$//')"
      '';
  });

  services.syncthing.enable = true;

  services.gvfs.enable = true;

  # powerManagement.cpuFreqGovernor = "powersave";
  powerManagement.cpuFreqGovernor = "performance";

  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;

  # List packages installed in system profile. To search, run:
  # $ nix search wget
  environment.systemPackages = with pkgs; [
    swaylock
    # waybar
    grim # for wayland screenshot
    slurp # for wayland crop
    wl-clipboard
    mako # for wayland notifications

    vim # Do not forget to add an editor to edit configuration.nix! The Nano editor is also installed by default.
    wget
    htop
    git
    fd
    ripgrep
    neovim
    lazygit
    kitty
    just
    dysk
    gdu
    zellij
    exiftool

    sshuttle
    keepassxc
    btrfs-progs
    alacritty
    nix-index

    monero-gui
    zapret
    lm_sensors
    mangohud

    # wireshark
    gdb
    cgdb

    xsel
    xclip

    gamescope
    gnome-disk-utility
    btdu
    compsize

    nix-tree
    nixd

    nvtopPackages.full
  ];

  programs.firejail.enable = true;

  nix.settings.experimental-features = [ "nix-command" "flakes" ];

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

  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It‘s perfectly fine and recommended to leave
  # this value at the release version of the first install of this system.
  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.stateVersion = "26.11"; # Did you read the comment?

}
