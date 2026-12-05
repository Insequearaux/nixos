{inputs,...}:{
  programs = {
    nushell = {
      package = inputs.korimer-flake.packages.x86_64-linux.posix-nu;
      enable = true;
      loadSessionVariables = true;
      
      extraConfig = ''
        fastfetch
      '';
      extraEnv = ''
    $env.config.use_kitty_protocol = true
        '';
      settings = {
        show_banner = "short";
      };


  };
  carapace = {
    enable = true;
    enableNushellIntegration = true;
  };
  };
}
