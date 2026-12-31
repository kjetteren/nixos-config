let
  # caelestia puts its two accent colours in these slots of the terminal palette
  primary = "38;5;16";
  tertiary = "38;5;18";

  line = key: type: format: { inherit key type format; };

  # Only the interface that carries the traffic matches, so just one of these shows up
  vpn =
    state: icon: namePrefix:
    line icon "localip" "VPN ${state}, {ipv4}"
    // {
      inherit namePrefix;
      showPrefixLen = false;
    };
in
{
  programs.fastfetch = {
    enable = true;
    settings = {
      logo = {
        type = "file";
        source = ./logo.txt;
        padding = {
          top = 1;
          left = 2;
          right = 3;
        };
        color = {
          "1" = primary;
          "2" = tertiary;
          # the shadow: as text colour, as background, and no background
          "3" = "38;5;0";
          "4" = "48;5;0";
          "5" = "49";
        };
      };

      display = {
        separator = "";
        key.width = 4;
        color = {
          keys = primary;
          title = tertiary;
        };
        disableLinewrap = true;
        duration.abbreviation = true;
        percent.type = 1; # just the number
        size = {
          maxPrefix = "GB";
          ndigits = 0;
        };
      };

      modules = [
        {
          type = "title";
          format = "{#keys}{user-name}{#}{#2}@{#}{#title}{host-name}";
        }
        "break"
        (line "󱄅" "os" "{pretty-name}")
        (
          line "󰌨" "command" "Generation {result~7,-5}" // { text = "readlink /nix/var/nix/profiles/system"; }
        )
        # nix-system already contains the packages from nix-user
        (line "󰏖" "packages" "{nix-system} nix, {flatpak-all} flatpak")
        (line "" "kernel" "{release}")
        # the wm module starts Hyprland to get the version, which takes longer than the rest together
        (line "" "command" "{result}" // { text = "hyprctl version | sed -n '1s/ built.*//p'"; })
        (line "󰆍" "shell" "{pretty-name} {version}")
        (line "󰅐" "uptime" "{formatted}")
        "break"
        (line "󰍛" "cpu" "{name}")
        # 16 characters, to leave out "Laptop GPU"
        (line "󰢮" "gpu" "{name~0,16}" // { hideType = "integrated"; })
        (line "" "memory" "{used} / {total}")
        (line "󰓡" "swap" "{used} / {total}")
        (line "󰋊" "disk" "{size-used} / {size-total}" // { folders = "/"; })
        (line "󰁹" "battery" "{capacity}")
        "break"
        (vpn "on" "󰕥" "proton")
        (vpn "off" "{#title}󰦞" "wl")
        (vpn "off" "{#title}󰦞" "en")
        "break"
      ];
    };
  };
}
