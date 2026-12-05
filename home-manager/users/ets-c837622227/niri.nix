{pkgs,...}:
{

  wayland.windowManager.niri = {
    settings = {
      _children = [
      {
        output = {

          _args = ["DP-1"];
          _children = [

          {mode = "1920x1080@60";}
          {scale = 1.0;}
          {position = {
                        _props = {x=3000;y=456;}; 
                      };}
          ];
        };
      }{
        output = {

          _args = ["DP-2"];
          _children = [

          {mode = "1920x1080@60";}
          {scale = 1.0;}
          {position = {
                        _props = {x=1080;y=456;}; 
                      };}
          ];
        };
      }{
        output = {

          _args = ["DP-3"];
          _children = [

          {mode = "1920x1080@60";}
          {scale = 1.0;}
          {transform = "270";}
          {position = {
                        _props = {x=4920;y=0;}; 
                      };}
          ];
        };
      }{
        output = {

          _args = ["HDMI-A-1"];
          _children = [

          {mode = "1920x1080@60";}
          {scale = 1.0;}
          {transform = "90";}
          {position = {
                        _props = {x=0;y=0;}; 
                      };}
          ];
        };
      }
    {
      window-rule._children = [
        {match._props = {app-id="kitty";};}
        {default-column-width = {proportion = 0.600;};}
      ];
    }
    ];
    };
    extraConfig = ''
      spawn-at-startup "waylandar-widget"
      '';
  };
  }
