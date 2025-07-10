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
      "helix.nix"
      "rime"
      "mathematica"
      "qutebrowser.nix"
      "zathura.nix"
      "dropbox.nix"
      "catppuccin.nix"
    ];
  home.stateVersion = "23.05";
}
