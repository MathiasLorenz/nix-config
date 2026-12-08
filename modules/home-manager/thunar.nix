{ config, ... }:
{
  # Thunar itself (and the xfconf daemon) is enabled system-wide in
  # modules/nixos/programs.nix; this only manages user settings.
  xfconf.settings.thunar = {
    "last-view" = "ThunarDetailsView"; # list view
    "last-show-hidden" = true; # show dotfiles
  };

  # Sidebar bookmarks (GTK bookmarks file, shared with other GTK apps).
  # NB: this owns the whole file, so bookmarks added in the GUI are lost on switch.
  gtk.gtk3.bookmarks = [
    "file://${config.home.homeDirectory}/Documents"
  ];
}
