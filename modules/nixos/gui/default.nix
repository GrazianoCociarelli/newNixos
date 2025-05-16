{ pkgs, ... }:
{
  services.xserver = {
    enable = true;
    autorun = false;
 
    windowManager.dwm = {
      enable = true;
      package = pkgs.dwm.overrideAttrs {
        src = ./dwm;
      };
    };
    displayManager.startx.enable = true;
    

    videoDrivers = [ "modesetting" ];
  };

  nixpkgs.overlays = [
    (final: prev: {
      slstatus = prev.slstatus.overrideAttrs {
        src = ./status;
      };
    })
    
    (final: prev: {
      dmenu = prev.dmenu.overrideAttrs {
        src = ./dmenu;
      };
    })
  ];
  
}
