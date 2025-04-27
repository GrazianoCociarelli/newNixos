{
  imports = 
  let
    modulesHomePath = ../../modules/home-manager;
    setPath = map (file: modulesHomePath + ("/" + file) );
  in
    setPath
    [
      "startx.nix"
      "alacritty.nix"
      "nvim"
      "rime"
      "qutebrowser.nix"
      "zathura.nix"
      "mathematica.nix"
      "dropbox.nix"
      "catppuccin.nix"
    ];
  home.stateVersion = "23.05";
}
