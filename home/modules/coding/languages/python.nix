{ config, lib, pkgs, ... }:
{
 home.packages = with pkgs; [
  pyright
  python3
  python3Packages.pip
];
}
