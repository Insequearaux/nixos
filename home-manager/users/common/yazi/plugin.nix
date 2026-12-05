{pkgs,inputs,...}:{
  programs.yazi = 
  let
  mkYaziPlugin = builtins.mapAttrs
  (name: setup: {
    package = pkgs.yaziPlugins.${name};
    setup = setup;
   });
  in
  {
    plugins = mkYaziPlugin{
      git = true;
      mediainfo = true;
      zoom = false;
      smart-enter = false;
      smart-paste = false;
      smart-filter = false;
      jump-to-char = false;
      ouch = false;
      convert = false;
      mount = false;
      sudo = false;
      wl-clipboard = false;
      split-tabs = false;
      allmytoes = true;
      office = false;
      bypass = false;
      compress = false;
    };
  };
                  }

