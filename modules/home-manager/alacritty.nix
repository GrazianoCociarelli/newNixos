{
  programs.alacritty = {
    enable = true;
    settings = {
      font = {
        normal = {
          family = "FiraCode Nerd Font";
          style = "Regular";
        };
        size = 12;
      };
      env.WINIT_X11_SCALE_FACTOR = "1.5";
    };
  };
}
