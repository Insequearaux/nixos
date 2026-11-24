{pkgs,lib,inputs,config,...}:  let
yazi =lib.getExe pkgs.yazi;
kitty = lib.getExe pkgs.kitty;
yazidesktop = pkgs.makeDesktopItem { name = "yaziopen";
  desktopName = "yaziopen";
  exec = "${kitty} --title filePicker -e ${yazi}" ;
  terminal = false;};
in {
  home = {
    sessionVariables = {
      GDK_DEBUG = "portals";
      GTK_USE_PORTAL = 0;
    };
  };
#  home.packages = [
#    yazidesktop
#  ];
  xdg = {      
    desktopEntries.yazi = {
      name = "Yazi";
      exec = "kitty -e yazi %u";
      terminal = false;
      mimeType = [ "inode/directory" ];
    };

    portal = {
      enable = true;
      xdgOpenUsePortal = true;
      extraPortals = with pkgs; [
        xdg-desktop-portal-termfilechooser 
          xdg-desktop-portal-wlr
          xdg-desktop-portal-gtk
          #inputs.yazi-picker.packages.${pkgs.system}.portal
      ];
#    configPackages = with pkgs; lib.mkForce [
#      xdg-desktop-portal-wlr
#      xdg-desktop-portal-gtk
#    ];
#
      config =  {
        common = {
          default = [ "gtk" ];
          "org.freedesktop.impl.portal.Screenshot" = [ "wlr" ];
          "org.freedesktop.impl.portal.ScreenCast" = [ "wlr" ];
          "org.freedesktop.impl.portal.AppChooser" = [ "gtk" ];
          "org.freedesktop.impl.portal.FileChooser" =[ "termfilechooser" ];
        };
        niri = {
          default = [ "gtk" ];
          "org.freedesktop.impl.portal.Screenshot" = [ "wlr" ];
          "org.freedesktop.impl.portal.ScreenCast" = [ "wlr" ];
          "org.freedesktop.impl.portal.AppChooser" = [ "gtk" ];
          "org.freedesktop.impl.portal.FileChooser" =[ "termfilechooser" ];
        };
      };
    };

    configFile."niri-mimeapps.list".source =
      config.lib.file.mkOutOfStoreSymlink "${config.xdg.configHome}/mimeapps.list";

    configFile."xdg-desktop-portal-wlr/config" = {
      enable = true;
      text = lib.generators.toINI {} {
        screencast = { 
          chooser_type = "simple";
          chooser_cmd = "${pkgs.wlr-utils}/bin/wlr-chooser";
        };
      };
    };
    configFile."xdg-desktop-portal-termfilechooser/config" = {
      enable = false;
      force = true;
      text =  ''
        [filechooser]
        cmd=${pkgs.xdg-desktop-portal-termfilechooser}/share/xdg-desktop-portal-termfilechooser/yazi-wrapper.sh
          default_dir=$HOME
          env=TERMCMD=alacritty --title="filePicker" -e ${pkgs.yazi}
      open_mode=suggested
        save_mode=suggested
        '';
    };

  };
}

