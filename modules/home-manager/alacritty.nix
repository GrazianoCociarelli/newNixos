{
  programs.alacritty = {
    enable = true;
    settings = {
      font = {
        normal = {
          family = "JetBrains Mono Nerd Font";
          style = "Regular";
        };
        size = 9;
      };
      env.WINIT_X11_SCALE_FACTOR = "1.5";
    };
  };
}
