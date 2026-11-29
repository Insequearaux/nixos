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
      };
      open = {
        prepend_rules = [
#        { mime = "application/vnd.oasis.opendocument.text"; use = "ibreoffice"; }
#        { url = "*.odt"; use = "libreoffice"; }
        ];
        rules = [
        {
          mime = "application/zip";
          use = [ "extract" ];
        }
        {
          url = "*";
          use = [ "xdg-open" ];
        }
        ];
      };
    };
  };
                  }

