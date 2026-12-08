{ pkgs, username, ... }:
{
  programs = {
    nh = {
      enable = true;
      clean = {
        enable = true;
      };
    };

    _1password.enable = true; # cli
    _1password-gui = {
      enable = true;
      polkitPolicyOwners = [ username ];
    };

    localsend = {
      enable = true;
      openFirewall = true;
    };

    # GUI file manager (e.g. for drag and drop into 1Password)
    thunar.enable = true;
    xfconf.enable = true; # persist Thunar settings
  };

  services = {
    gvfs.enable = true; # trash, removable media and network mounts in Thunar
    tumbler.enable = true; # thumbnails in Thunar
  };

  nixpkgs.config.allowUnfreePredicate =
    pkg:
    builtins.elem (pkgs.lib.getName pkg) [
      "slack"
      "1password"
      "1password-cli"
      "widevine-cdm"
      "steam"
      "steam-unwrapped"
      "postman"
      "claude-code"
    ];
}
