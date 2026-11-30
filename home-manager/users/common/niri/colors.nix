{config,...}:{
  wayland.windowManager.niri = 
  let 
  colors = config.lib.stylix.colors.withHashtag;
  in
  {
    settings = {
layout = {
  focus-ring = {
    active-gradient._props = {from=colors.base02; to=colors.base04; angle = 75;};
    inactive-gradient._props = {from=colors.base00; to=colors.base01; angle = 45;};
  };
};     
    };
  };
             }
