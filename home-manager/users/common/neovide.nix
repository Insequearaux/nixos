{pkgs,...}:
{
  programs.neovide = {
    enable = true;
    package = pkgs.neovide;
    settings = {
      frame = "full";
      tabs = true;
      vsync = true;
      wsl = false;
    };
  };
}
