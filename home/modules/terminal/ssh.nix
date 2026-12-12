{ config, inputs, lib, ... }:
let 
    keyFile = "${config.home.homeDirectory}/.config/sops/age/keys.txt";
in 
{
	programs.ssh.enable = false;

    imports = [
        inputs.sops-nix.homeManagerModules.sops
    ];

    home.sessionVariables = {
        SOPS_AGE_KEY_FILE = keyFile;
    };

    sops = {
         age = {
             sshKeyPaths = ["${config.home.homeDirectory}/.ssh/user"];
             keyFile = keyFile;
             generateKey = true;
        };
        # gnupg.home = lib.mkIf config.programs.gpg.enable config.programs.gpg.homedir;
    
        defaultSopsFile = ../../../secrets/users/wamu-m.yaml;
        validateSopsFiles = false;
    };
}
