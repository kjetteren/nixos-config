{
  config,
  pkgs,
  inputs,
  ...
}:
let
  cursor = config.home-manager.users.kjetteren.home.pointerCursor;
in
{
  imports = [ inputs.silentSDDM.nixosModules.default ];

  environment.systemPackages = [ cursor.package ];
  services.displayManager = {
    defaultSession = "hyprland-uwsm";
    sddm = {
      enable = true;
      extraPackages = [ pkgs.kdePackages.qtvirtualkeyboard ];
      settings.General.InputMethod = "qtvirtualkeyboard";
      settings.Users.RememberLastSession = false;
      settings.Theme = {
        CursorTheme = cursor.name;
        CursorSize = cursor.size;
      };
      wayland.enable = true;
    };
  };

  programs.silentSDDM = {
    enable = true;
    theme = "nord";
    profileIcons = {
      kjetteren = ../users/kjetteren/icon.png;
    };
    settings = {
      "General" = {
        DisplayServer = "wayland";
        GreeterEnvironment = "QT_WAYLAND_SHELL_INTEGRATION=layer-shell";
      };
    };
  };
}
