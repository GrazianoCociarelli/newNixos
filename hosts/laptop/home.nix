{
  imports = 
  let
    modulesHomePath = ../../modules/home-manager;
    setPath = map (file: modulesHomePath + "/" +
    builtins.removePrefix "./" file);
  in
    setPath
    [
      ./startx.nix
      ./alacritty.nix
      ./nvim
      ./rime
      ./qutebrowser.nix
      ./zathura.nix
      ./mathematica.nix
      ./dropbox.nix
    ];
  home.stateVersion = "23.05";
}
