{
  config,
  lib,
  pkgs,
  inputs,
  ...
}:
let
  # Steam runs this for Power > Switch to Desktop when started with -steamos3
  steamos-session-select = pkgs.writeShellScriptBin "steamos-session-select" ''
    exec steam -shutdown
  '';

  steam-console = pkgs.writeShellApplication {
    name = "steam-console";
    runtimeInputs = [
      pkgs.coreutils
      config.programs.gamescope.package
      config.programs.steam.package
      pkgs.mangohud
    ];
    text = ''
      args=(--steam --mangoapp --prefer-output '*,eDP-1')

      card=$(readlink -f /dev/dri/amd-card || true)
      gpu=/sys/class/drm/''${card##*/}/device
      if [[ -r $gpu/vendor && -r $gpu/device ]]; then
        vendor=$(<"$gpu/vendor")
        device=$(<"$gpu/device")
        args+=(--prefer-vk-device "''${vendor#0x}:''${device#0x}")
      fi

      # Steam writes the performance overlay level here; start with it hidden
      export MANGOHUD_CONFIGFILE="''${XDG_RUNTIME_DIR:-/tmp}/steam-console-mangohud.conf"
      echo no_display >"$MANGOHUD_CONFIGFILE"

      export STEAM_ENABLE_VOLUME_HANDLER=1
      exec gamescope "''${args[@]}" -- env \
        __NV_PRIME_RENDER_OFFLOAD=1 \
        __NV_PRIME_RENDER_OFFLOAD_PROVIDER=NVIDIA-G0 \
        __GLX_VENDOR_LIBRARY_NAME=nvidia \
        __VK_LAYER_NV_optimus=NVIDIA_only \
        steam -gamepadui -steamos3 -pipewire-dmabuf
    '';
  };

  steam-console-session =
    (pkgs.writeTextDir "share/wayland-sessions/steam-console.desktop" ''
      [Desktop Entry]
      Name=Console Mode
      Comment=Steam's Deck UI in gamescope
      Exec=${lib.getExe steam-console}
      Type=Application
      DesktopNames=gamescope
    '').overrideAttrs
      (_: {
        passthru.providedSessions = [ "steam-console" ];
      });
in
{
  imports = [ inputs.epic-games-launcher.nixosModules.default ];
  programs.epic-games-launcher.enable = true;
  programs.steam = {
    enable = true;
    protontricks.enable = true;
    extraCompatPackages = [ pkgs.proton-ge-bin ];
    extraPackages = [ steamos-session-select ];
  };
  programs.gamescope.enable = true;
  services.displayManager.sessionPackages = [ steam-console-session ];
  hardware.xone.enable = true;
  hardware.xpadneo.enable = true;
  programs.ydotool.enable = true;
}
