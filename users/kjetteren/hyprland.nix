{ config, lib, ... }:
{
  wayland.windowManager.hyprland = {
    enable = true;
    systemd.enable = false; # managed by UWSM
    package = null;
    portalPackage = null;
    configType = "lua";
    settings = {
      mod = {
        _var = "SUPER";
      };
      monitor = [
        {
          output = "eDP-1";
          mode = "1920x1080@300";
          position = "1920x0";
          scale = 1;
        }
        {
          output = "HDMI-A-1";
          mode = "1920x1080@60";
          position = "0x0";
          scale = 1;
        }
      ];
      workspace_rule = [
        {
          workspace = "1";
          monitor = "HDMI-A-1";
          default = true;
        }
        {
          workspace = "2";
          monitor = "eDP-1";
          default = true;
        }
      ];
      config = {
        input = {
          kb_layout = "gb,ru";
          kb_options = "grp:win_space_toggle";
          follow_mouse = 1;
          touchpad = {
            natural_scroll = true;
          };
        };
        general = {
          border_size = 2;
          gaps_in = 5;
          gaps_out = 10;
        };
        decoration = {
          rounding = 12;
        };
        misc = {
          disable_hyprland_logo = true;
          disable_splash_rendering = true;
          mouse_move_enables_dpms = true;
          key_press_enables_dpms = true;
          allow_session_lock_restore = true;
        };
      };
      bind = [
        {
          _args = [
            (lib.generators.mkLuaInline ''mod .. " + mouse:272"'')
            (lib.generators.mkLuaInline "hl.dsp.window.drag()")
            { mouse = true; }
          ];
        }
        {
          _args = [
            (lib.generators.mkLuaInline ''mod .. " + A"'')
            (lib.generators.mkLuaInline ''hl.dsp.exec_cmd("sh -c 'while true; do ydotool click 0xC0; sleep 0.01; done'")'')
          ];
        }
        {
          _args = [
            (lib.generators.mkLuaInline ''mod .. " + SHIFT + A"'')
            (lib.generators.mkLuaInline ''hl.dsp.exec_cmd("pkill -f 'ydotool click 0xC0'")'')
          ];
        }
        {
          _args = [
            (lib.generators.mkLuaInline ''mod .. " + B"'')
            (lib.generators.mkLuaInline ''hl.dsp.exec_cmd("uwsm app -- brave")'')
          ];
        }
        {
          _args = [
            (lib.generators.mkLuaInline ''mod .. " + RETURN"'')
            (lib.generators.mkLuaInline ''hl.dsp.exec_cmd("uwsm app -- alacritty")'')
          ];
        }
        {
          _args = [
            (lib.generators.mkLuaInline ''mod .. " + E"'')
            (lib.generators.mkLuaInline ''hl.dsp.exec_cmd("uwsm app -- thunar")'')
          ];
        }
        {
          _args = [
            (lib.generators.mkLuaInline ''mod .. " + CTRL + RETURN"'')
            (lib.generators.mkLuaInline ''hl.dsp.global("caelestia:launcher")'')
          ];
        }
        {
          _args = [
            (lib.generators.mkLuaInline ''mod .. " + Q"'')
            (lib.generators.mkLuaInline "hl.dsp.window.close()")
          ];
        }
        {
          _args = [
            (lib.generators.mkLuaInline ''mod .. " + F"'')
            (lib.generators.mkLuaInline "hl.dsp.window.fullscreen({ mode = 0 })")
          ];
        }
        {
          _args = [
            (lib.generators.mkLuaInline ''mod .. " + T"'')
            (lib.generators.mkLuaInline ''hl.dsp.window.float({ action = "toggle" })'')
          ];
        }
        {
          _args = [
            (lib.generators.mkLuaInline ''mod .. " + left"'')
            (lib.generators.mkLuaInline ''hl.dsp.focus({ direction = "l" })'')
          ];
        }
        {
          _args = [
            (lib.generators.mkLuaInline ''mod .. " + right"'')
            (lib.generators.mkLuaInline ''hl.dsp.focus({ direction = "r" })'')
          ];
        }
        {
          _args = [
            (lib.generators.mkLuaInline ''mod .. " + up"'')
            (lib.generators.mkLuaInline ''hl.dsp.focus({ direction = "u" })'')
          ];
        }
        {
          _args = [
            (lib.generators.mkLuaInline ''mod .. " + down"'')
            (lib.generators.mkLuaInline ''hl.dsp.focus({ direction = "d" })'')
          ];
        }
        {
          _args = [
            (lib.generators.mkLuaInline ''mod .. " + SHIFT + right"'')
            (lib.generators.mkLuaInline "hl.dsp.window.resize({ x = 100, y = 0, relative = true })")
          ];
        }
        {
          _args = [
            (lib.generators.mkLuaInline ''mod .. " + SHIFT + left"'')
            (lib.generators.mkLuaInline "hl.dsp.window.resize({ x = -100, y = 0, relative = true })")
          ];
        }
        {
          _args = [
            (lib.generators.mkLuaInline ''mod .. " + SHIFT + down"'')
            (lib.generators.mkLuaInline "hl.dsp.window.resize({ x = 0, y = 100, relative = true })")
          ];
        }
        {
          _args = [
            (lib.generators.mkLuaInline ''mod .. " + SHIFT + up"'')
            (lib.generators.mkLuaInline "hl.dsp.window.resize({ x = 0, y = -100, relative = true })")
          ];
        }
        {
          _args = [
            "Print"
            (lib.generators.mkLuaInline ''hl.dsp.exec_cmd("grimblast copy output")'')
          ];
        }
        {
          _args = [
            (lib.generators.mkLuaInline ''mod .. " + Print"'')
            (lib.generators.mkLuaInline ''hl.dsp.exec_cmd("grimblast copy area")'')
          ];
        }
        {
          _args = [
            "XF86MonBrightnessUp"
            (lib.generators.mkLuaInline ''hl.dsp.exec_cmd("brightnessctl -q s +10%")'')
            {
              locked = true;
              repeating = true;
            }
          ];
        }
        {
          _args = [
            "XF86MonBrightnessDown"
            (lib.generators.mkLuaInline ''hl.dsp.exec_cmd("brightnessctl -q s 10%-")'')
            {
              locked = true;
              repeating = true;
            }
          ];
        }
        {
          _args = [
            "XF86AudioMute"
            (lib.generators.mkLuaInline ''hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle")'')
            { locked = true; }
          ];
        }
        {
          _args = [
            "XF86AudioMicMute"
            (lib.generators.mkLuaInline ''hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle")'')
            { locked = true; }
          ];
        }
        {
          _args = [
            "XF86AudioPlay"
            (lib.generators.mkLuaInline ''hl.dsp.exec_cmd("playerctl play-pause")'')
            { locked = true; }
          ];
        }
        {
          _args = [
            "XF86AudioPause"
            (lib.generators.mkLuaInline ''hl.dsp.exec_cmd("playerctl pause")'')
            { locked = true; }
          ];
        }
        {
          _args = [
            "XF86AudioNext"
            (lib.generators.mkLuaInline ''hl.dsp.exec_cmd("playerctl next")'')
            { locked = true; }
          ];
        }
        {
          _args = [
            "XF86AudioPrev"
            (lib.generators.mkLuaInline ''hl.dsp.exec_cmd("playerctl previous")'')
            { locked = true; }
          ];
        }
      ]
      ++ [
        {
          _args = [
            "XF86AudioRaiseVolume"
            (lib.generators.mkLuaInline ''hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+")'')
            {
              locked = true;
              repeating = true;
            }
          ];
        }
        {
          _args = [
            "XF86AudioLowerVolume"
            (lib.generators.mkLuaInline ''hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-")'')
            {
              locked = true;
              repeating = true;
            }
          ];
        }
      ]
      ++ (builtins.concatLists (
        builtins.genList (
          i:
          let
            ws = i + 1;
          in
          [
            {
              _args = [
                (lib.generators.mkLuaInline ''mod .. " + code:1${toString i}"'')
                (lib.generators.mkLuaInline ''hl.dsp.focus({ workspace = "${toString ws}" })'')
              ];
            }
            {
              _args = [
                (lib.generators.mkLuaInline ''mod .. " + SHIFT + code:1${toString i}"'')
                (lib.generators.mkLuaInline ''hl.dsp.window.move({ workspace = "${toString ws}" })'')
              ];
            }
          ]
        ) 9
      ));
    };
  };

  systemd.user.services.caelestia.Service = {
    KillMode = "process";
    RestartSec = lib.mkForce "2s";
  };

  programs.caelestia = {
    enable = true;
    cli.enable = true;
    systemd.environment = [ "QS_ICON_THEME=${config.gtk.iconTheme.name}" ];
    settings = {
      appearance.transparency.enabled = false;
      background = {
        wallpaperEnabled = true;
        enabled = true;
        desktopClock = {
          enabled = true;
          background = {
            enabled = true;
            blur = true;
            opacity = 0.7;
          };
          shadow = {
            enabled = true;
            opacity = 0.7;
            blur = 0.4;
          };
        };
      };
      bar = {
        activeWindow = {
          compact = false;
          inverted = false;
        };
        clock = {
          background = false;
          showDate = false;
          showSeconds = false;
        };
        persistent = true;
        statusIcons = [
          {
            id = "lockStatus";
            enabled = true;
          }
          {
            id = "audio";
            enabled = true;
          }
          {
            id = "microphone";
            enabled = true;
          }
          {
            id = "kbLayout";
            enabled = true;
          }
          {
            id = "network";
            enabled = true;
          }
          {
            id = "bluetooth";
            enabled = true;
          }
          {
            id = "battery";
            enabled = true;
          }
        ];
        tray = {
          background = false;
          compact = false;
          recolour = false;
        };
      };
      dashboard.showClockSeconds = true;
      general.apps.terminal = [
        "alacritty"
        "-e"
      ];
      general.idle = {
        inhibitWhenAudio = true;
        lockBeforeSleep = true;
        timeouts = [
          {
            idleAction = "lock";
            timeout = 180;
          }
          {
            idleAction = [
              "systemctl"
              "suspend"
            ];
            timeout = 300;
          }
        ];
      };
      session.commands.logout = [
        "bash"
        "-c"
        "uwsm stop; sleep 2; pkill -KILL -u $(whoami)"
      ];
      notifs.openExpanded = true;
      services.weatherUnits = "Celsius";
    };
  };
}
