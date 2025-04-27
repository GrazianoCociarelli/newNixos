{
  home.file.".background.png".source = ../asserts/background.png;
  home.file.".xinitrc".text = 
"slstatus &
picom &
fcitx5 -d -r &
QT_IM_MODULE=fcitx5
exec dwm";
}
