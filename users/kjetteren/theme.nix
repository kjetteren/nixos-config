{ pkgs, ... }: {
  home.pointerCursor = {
    enable = true;
    gtk.enable = true;
    x11.enable = true;
    package = pkgs.bibata-cursors;
    name = "Bibata-Modern-Classic";
    size = 24;
  };

  gtk = {
    enable = true;
    # caelestia sets these two on every colour or wallpaper change, so keep them the same
    theme = {
      package = pkgs.adw-gtk3;
      name = "adw-gtk3-dark";
    };
    iconTheme = {
      package = pkgs.papirus-icon-theme;
      name = "Papirus-Dark";
    };
    font = {
      name = "Sans";
      size = 11;
    };
    gtk4.theme = null;
  };

  # GTK reads caelestia's colours only when a program starts, so restart the file
  # dialog service when they change. The delay bundles quick changes into one restart
  systemd.user.paths.gtk-colours = {
    Unit = {
      Description = "Watch the GTK colours caelestia writes";
      PartOf = [ "graphical-session.target" ];
    };
    Path.PathChanged = "%h/.config/gtk-3.0/gtk.css";
    Install.WantedBy = [ "graphical-session.target" ];
  };
  systemd.user.services.gtk-colours = {
    Unit.Description = "Restart the file dialog service after a colour change";
    Service = {
      Type = "oneshot";
      ExecStartPre = "${pkgs.coreutils}/bin/sleep 2";
      ExecStart = "${pkgs.systemd}/bin/systemctl --user --no-block try-restart xdg-desktop-portal-gtk.service";
    };
  };

  # For the same reason, don't let Thunar stay in the background after its last window
  xdg.configFile."systemd/user/thunar.service.d/override.conf".text = ''
    [Service]
    ExecStart=
    ExecStart=/run/current-system/sw/bin/Thunar --gapplication-service
  '';
}
