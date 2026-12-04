{ pkgs, lib, config, ...}:
{
    home.packages = with pkgs; [
        bitwarden-desktop
    ];
}
