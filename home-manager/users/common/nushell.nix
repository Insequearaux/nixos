{inputs,...}:{
  programs = {
    nushell = {
      package = inputs.korimer-flake.packages.x86_64-linux.posix-nu;
      enable = true;
      loadSessionVariables = true;
      
      extraConfig = ''
      fastfetch
      '';


  };
  carapace = {
    enable = true;
    enableNushellIntegration = true;
  };
  };
}
