{ inputs, pkgs, ... }:

{
  imports = [
    ../../modules
  ];

  home.username = "scarey";
  home.homeDirectory = "/home/scarey";

  nixpkgs.config.allowUnfree = true;

  home.packages = with pkgs; [
    chiaki-ng
    claude-code
    kubectl
    kubelogin-oidc
    lutris
    obsidian
    openscad
    osu-lazer-bin
    prismlauncher
    runelite
    vintagestory
    vlc

    # TODO: drop once nixpkgs#596428 reaches nixos-unstable
    (pkgs.callPackage "${pkgs.applyPatches {
      name = "discord-updater-fix";
      src = "${inputs.nixpkgs}/pkgs/by-name/di/discord";
      patches = [
        (pkgs.fetchpatch {
          url = "https://github.com/NixOS/nixpkgs/pull/596428.diff";
          relative = "pkgs/by-name/di/discord";
          hash = "sha256-TcRjeGVOPQLSeYE4zxAamcyfs/71/4KcmIbvRoD00QY=";
        })
      ];
    }}/package.nix" { })
  ];

  scarey.home = {
    auto-upgrade = {
      enable = true;
      flake = "github:scareyo/config";
      dates = "07:30 UTC";
    };

    git = {
      enable = true;
      name = "Samuel Carey";
      email = "sam@scarey.me";
    };

    gnome = {
      enable = true;
      pinned = [
        "org.gnome.Nautilus.desktop"
        "firefox.desktop"
        "com.mitchellh.ghostty.desktop"
        "discord.desktop"
        "steam.desktop"
      ];
    };

    brave.enable = true;
    firefox.enable = true;
    fonts.enable = true;
    ghostty.enable = true;
    gpg.enable = true;
    gpg.ssh.enable = true;

    nvim = {
      enable = true;
      neovide.enable = true;
    };

    zsh.enable = true;
  };

  programs.mangohud.enable = true;

  home.stateVersion = "24.05";
}
