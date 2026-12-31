{
  config,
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
      settings.Users.RememberLastSession = false;
      settings.Theme = {
        CursorTheme = cursor.name;
        CursorSize = cursor.size;
      };
    };
  };

  programs.silentSDDM = {
    enable = true;
    theme = "nord";
    profileIcons = {
      kjetteren = ../users/kjetteren/icon.png;
    };
  };
}
