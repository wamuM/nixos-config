{ config, inputs, lib, ... }:
{
	programs.ssh.enable = false;

    imports = [
        inputs.sops-nix.homeManagerModules.sops
    ];

    sops = {
         age = {
             sshKeyPaths = ["${config.home.homeDirectory}/.ssh/user"];
        };
        # gnupg.home = lib.mkIf config.programs.gpg.enable config.programs.gpg.homedir;
    
        defaultSopsFile = ../../../secrets/users/wamu-m.yaml;
        validateSopsFiles = false;
    };
}
