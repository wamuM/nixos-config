{ pkgs, inputs, config, ... }:
let
  sops-wrapped = pkgs.writeShellScriptBin "sops" ''
    if [ "$(id -u)" -eq 0 ]; then
      export SOPS_AGE_KEY_FILE="''${SOPS_AGE_KEY_FILE:-${config.sops.age.keyFile}}"
    else
      export SOPS_AGE_SSH_PRIVATE_KEY_FILE="''${SOPS_AGE_SSH_PRIVATE_KEY_FILE:-$HOME/.ssh/user}"
    fi
    exec ${pkgs.sops}/bin/sops "$@"
  '';
in
{
  imports = [
    inputs.sops-nix.nixosModules.sops
  ];

  environment.systemPackages = [
    sops-wrapped
  ];

  sops = {
    defaultSopsFile = ../../../secrets/common.yaml;
    validateSopsFiles = false;

    age = {
      sshKeyPaths = [ "/etc/ssh/host" ];
      keyFile = "/var/lib/sops-nix/key.txt";
      generateKey = true;
    };
  };
}
