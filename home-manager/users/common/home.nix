 {
  nixpkgs.config.allowUnfree = true;
  services = {
    mpris-proxy.enable = true;
  };
  home = {
    sessionVariables = {
      EDITOR = "nvim";
    };
  };
}
