{pkgs,inputs,...}:{
  programs.yazi = {
    enable = true;
    keymap = {
      mgr = {
        prepend_keymap = [
        {
          on = ["T"];
          run = "shell \'kitty --working-directory \"$PWD\" &\' --orphan";
          desc = "open kitty in current dir";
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
          on = ["P"];
          run = "plugin smart-paste";
          desc = "smart paste";
        }       
        {
          on = ["p"];
          run = "paste";
          desc = "paste";
        } 
        {
          on = ["f"];
          run = "plugin jump-to-char";
          desc = "jump to char";
        }
        {
          on = ["C"];
          run = "plugin ouch";
          desc = "compress files";
        }
        ];
      };
    };
  };
                  }

