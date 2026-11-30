{pkgs,lib,...}:{
  services.wayle = {
    enable = true;
    package = pkgs.wayle;
    settings = {
      bar = {
        background-opacity = lib.mkForce 40;
        rounding = "full";
        shadow = "drop";
        button-variant = "basic";
        button-bg-opacity = lib.mkForce 0;
        scale = 0.65;
        layout = [
        {
          monitor = "*";
          show = true;
          left = [
            "media"
              "volume"
              "bluetooth"
              "microphone"
              "cava"
          ];
          center = [
            "clock"
              "niri-workspaces"
          ];
          right = [
            "cpu"
            "ram"
            "systray"
            "battery"
            "network"
            "brightness"
            "notifications"
          ];
        }
        ];
      };
      imports = [ "wayle-scheme.toml" ];
      modules = {
        battery = {
          icon-show = true;
          label-show = true;
          middle-click = "wayle power cycle";
        };
        volume = {
          scroll-up = "wayle audio output-volume +5";
          scroll-down = "wayle audio output-volume -5";
          middle-click = "wayle audio output-mute";
        };
        media = {
          middle-click = "wayle media play-pause";
          scroll-up = "/etc/nixos/home-manager/users/common/wayle-player-swap.sh next";
          scroll-down = "/etc/nixos/home-manager/users/common/wayle-player-swap.sh prev";
        };
        niri-workspaces = {
          display-mode = "icon";
          label-strategy = "index";
          app-icons-show = true;
        };
        brightness = {
          scroll-up = "brightnessctl --class=backlight set 10%-"; 
          scroll-down = "brightnessctl --class=backlight set +10%";
          middle-click = "systemctl --user is-active --quiet wlsunset && systemctl --user stop wlsunset || systemctl --user start wlsunset";
        };
        notification = {
          middle-click = "wayle notify dismiss-all";
        };
      };
    };
  };
           } 
