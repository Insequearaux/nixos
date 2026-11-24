{pkgs,inputs,...}:{
  programs.yazi = {
    enable = true;
    keymap = {
      mgr = {
        prepend_keymap = [
        {
          on = ["T"];
          run = "shell \'alacritty --working-directory \"$PWD\" &\' --orphan";
          desc = "open alacritty in current dir";
        }
        {
          on = ["!"];
          run = "shell \"$SHELL\" --block";
          desc = "Open $SHELL here";
        }
        {
          on = ["<enter>"];
          run = "plugin smart-enter";
          desc = "smart enter";
        }
        {
          on = ["p"];
          run = "plugin smart-paste";
          desc = "smart paste";
        }       {
          on = ["f"];
          run = "plugin jump-to-char";
          desc = "jump to char";
        }
        ];
      };
    };
  };
                  }

