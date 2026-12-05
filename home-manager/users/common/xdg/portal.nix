{pkgs,lib,inputs,config,...}: 
{
  home = {
    sessionVariables = {
      GDK_DEBUG = "portals";
      GTK_USE_PORTAL = 1;
    };
  };
  xdg = {      
    portal = {
      enable = true;
      xdgOpenUsePortal = true;
      extraPortals = with pkgs; [
        xdg-desktop-portal-termfilechooser 
          xdg-desktop-portal-wlr
          xdg-desktop-portal-gtk
      ];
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
#    configFile."xdg-desktop-portal-termfilechooser/config" = {
#      enable = true;
#      force = true;
#      text =  ''
#        [filechooser]
#        cmd=${pkgs.xdg-desktop-portal-termfilechooser}/share/xdg-desktop-portal-termfilechooser/yazi-wrapper.sh
#        default_dir=$HOME
#        env=TERMCMD=kitty --title="filePicker" -e ${lib.getExe pkgs.yazi}
#        open_mode=suggested
#        save_mode=suggested
#        '';
#    };

  };
}

