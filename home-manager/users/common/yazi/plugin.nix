{pkgs,inputs,...}:{
  programs.yazi = {
    plugins = {
      git = {
        package = pkgs.yaziPlugins.git;
        setup = true;
      };
      mediainfo = {
        package = pkgs.yaziPlugins.mediainfo;
        setup = true;
      };     zoom = {
        package = pkgs.yaziPlugins.zoom;
        setup = false;
      };
      smart-enter = {
        package = pkgs.yaziPlugins.smart-enter;
        setup = false;
      };
      smart-paste = {
        package = pkgs.yaziPlugins.smart-paste;
        setup = false;
      };
      smart-filter = {
        package = pkgs.yaziPlugins.smart-filter;
        setup = false;
      };
      jump-to-char = {
        package = pkgs.yaziPlugins.jump-to-char;
        setup = false;
      };
      ouch = {
        package = pkgs.yaziPlugins.ouch;
        setup = false;
      };
      convert = {
        package = pkgs.yaziPlugins.convert;
        setup = false;
      };
      mount = {
        package = pkgs.yaziPlugins.mount;
        setup = false;
      }; 
      sudo = {
        package = pkgs.yaziPlugins.sudo;
        setup = false;
      };
      wl-clipboard = {
        package = pkgs.yaziPlugins.wl-clipboard;
        setup = false;
      };
      split-tabs = {
        package = pkgs.yaziPlugins.split-tabs;
        setup = false;
      };
      allmytoes = {
        package = pkgs.yaziPlugins.allmytoes;
        setup = true;
      };
      office = {
        package = pkgs.yaziPlugins.office;
        setup = false;
      };
      bypass = {
        package = pkgs.yaziPlugins.bypass;
        setup = false;
      };
      yazi-picker = {
        package = inputs.yazi-picker.packages.${pkgs.system}.plugin;
        setup = false;
      };
      compress = {
        package = pkgs.yaziPlugins.compress;
      };
    };
  };
                  }

