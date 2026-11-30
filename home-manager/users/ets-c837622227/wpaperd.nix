{self,...}:{
  services.wpaperd = {
      enable = true;
      settings = {
        #exec = "../common/wpaperd-matugen-hook.sh";
        DP-2 = {
          path = "${self}/home-manager/wallpapers/landscape/main.jpg";
        };
        DP-3 = {
          path = "${self}/home-manager/wallpapers/portrait/side.jpg";
        };
        DP-1 = {
          path = "${self}/home-manager/wallpapers/landscape/main.jpg";
        };
        HDMI-A-1 = {
          path = "${self}/home-manager/wallpapers/portrait/side.jpg";
        };
	any = {
		path = "${self}/home-manager/wallpapers";
      };
    };
};
}
