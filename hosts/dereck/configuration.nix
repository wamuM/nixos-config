{pkgs, inputs, lib, config, ...}:
{
    networking.hostName = lib.mkForce "dereck";
    imports = [
        ./hardware-configuration.nix

        ../modules/docker.nix
        ../modules/flatpak.nix
        ../modules/syncthing.nix

        ../modules/sessions/awesome.nix

        ../modules/networks/eduroam.nix
        ../modules/networks/pronaos.nix
        ../modules/networks/upclink.nix
#        ../modules/networks/proton-vpn.nix

        ../modules/steam.nix

    ];

    programs.nm-applet.enable = true;
    programs.nix-ld.enable = true;
    programs.dconf.enable = true;

    # Boot
    boot.loader.systemd-boot.enable = true;
    boot.loader.efi.canTouchEfiVariables = true;
    boot.initrd.luks.devices."luks-0ecc02dc-38b2-4bc5-b30c-5c1e9e70111e".device = "/dev/disk/by-uuid/0ecc02dc-38b2-4bc5-b30c-5c1e9e70111e";

    nix.settings.experimental-features = [ "nix-command" "flakes" ];
    system.stateVersion = "26.05";
}
