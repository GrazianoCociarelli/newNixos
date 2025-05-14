{ pkgs }:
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
     (self: super: {
      slstatus = super.slstatus.overrideAttrs (oldAttrs: rec {
        patches =  [
          ./mystatus.patch
        ];
      });
    })
  ];
  
}
