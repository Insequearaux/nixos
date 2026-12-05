{pkgs,inputs,...}:{
  programs.yazi = {
    settings = {
      opener = {
#        libreoffice = [
#        {
#          run = ''libreoffice %s'';
#          orphan = true;
#          desc = "LibreOffice";
#        }
#        imv = [
#        { 
#          run = "imv %s";          
#          orphan = true; 
#          desc = "imv"; 
#        }
#        ];      
        extract = [
        {
          run = ''7zz x %s -o*'';
          desc = "Extract here with 7zip";
        }
        ];
        xdg-open = [
        {
          run = "xdg-open %s";
          orphan = true;
          desc = "Open with xdg-open";
        }
        ];
        nvim-open = [
        {
          run = "kitty -e nvim %s";
          orphan = true;
          desc = "Open with nvim";
        }
        ];
        portal-open = [
        {
          run = ''kitty %s'';
          orphan = true;
          desc = "Open with gtk app picker";
        }
        ];
      };
      open = {
        prepend_rules = [
#        { mime = "application/vnd.oasis.opendocument.text"; use = "ibreoffice"; }
#        { url = "*.odt"; use = "libreoffice"; }
        ];
        rules = [
        {
          url = "*/";
          use = ["nvim-open"];
        }
        {
          mime = "application/zip";
          use = [ "extract" ];
        }
        {
          url = "*";
          use = [ "xdg-open" "nvim-open" "portal-open" ];
        }
        ];
      };
    };
  };
                  }

