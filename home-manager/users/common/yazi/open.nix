{pkgs,inputs,...}:{
  programs.yazi = {
    settings = {
      mgr = {
        show_hidden = true;
      };
      opener = {
        
        extract = [
	{
          run = ''ouch d -y "$@"'';
          desc = "Extract here with ouch"; 
          for = "unix" ;
        }
        ];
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
#        { mime = "applications/vnd.oasis.opendocument.text"; use = "ibreoffice"; }
#        { url = "*.odt"; use = "libreoffice"; }
        {
          mime = "applications/zip";
          use = [ "extract" ];
        }
        ];
        rules = [
        {
          url = "*";
          use = [ "xdg-open" ];
        }
        ];
      };
    };
  };
                  }

