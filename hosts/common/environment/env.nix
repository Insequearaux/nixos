{pkgs,inputs,lib,...}:
let
system = pkgs.system;
in
{
  imports = [
    inputs.korimer-flake.nixosModules.nfsm-wrapper
  ];
  environment = {
    systemPackages = with pkgs; [
      home-manager
      xdg-utils
      xwayland-satellite
      neovide
      blueman
      emote
      imagemagick
      wtype
      wl-clipboard
      direnv
      grim
      slurp
      cava
      wdisplays
      #kdePackages.dolphin
      cifs-utils
      inputs.agenix.packages.x86_64-linux.default
      
      jdk
      xdg-desktop-portal
      vlc
      brightnessctl
      ddcutil
      xdg-desktop-portal-termfilechooser
      btop
      wine
      winetricks
      wineWow64Packages.stable
      bottles
      inputs.korimer-flake.packages.x86_64-linux.posix-nu
      htop
      zip
      _7zz
      ouch
      swayimg
      unzip
      xdg-utils
      #thunar
      ];
    variables = {
      NH_FLAKE = "/etc/nixos";
      NH_HOME_FLAKE = "/etc/nixos";
    };
  };
  programs = {
    xwayland = {
      enable = true;
    };
    nix-index-database.comma = {
      enable = true;
    };
    nh = {
      enable = true;
      clean.enable = true;
      clean.extraArgs = "--keep-since 14d --keep 6";
    };
    git = {
      enable = true;
    };
    neovim = {
      enable = true;
    };
    vim = {
      enable = true;
    };
    niri = {
      enable = true;
      nfsm.enable = true;
      useNautilus = false;
    };
  };
  users.defaultUserShell = inputs.korimer-flake.packages.x86_64-linux.posix-nu;


  fonts = {
    enableDefaultPackages = true;
    packages = [pkgs.nerd-fonts.droid-sans-mono];
    fontconfig = {
      useEmbeddedBitmaps = true;
      defaultFonts = {
        serif = [ "DroidSansMono" ];
        sansSerif = [ "DroidSansMono" ];
        monospace = [ "DroidSansMono" ];
      };
    };
  };


#system.activationScripts = {
#  homeswitch.text = ''
#     ${lib.getExe pkgs.nh} home switch -- --flake /etc/nixos
#    '';
#};

}
