{ config, inputs, lib, ... }:
{
	programs.ssh.enable = false;

    imports = [
        inputs.sops-nix.homeManagerModules.sops
    ];

    sops = {
         age = {
             sshKeyPaths = ["/home/${config.home.username}/.ssh/user"];
             keyFile = "/home/${config.home.username}/.config/sops/age/keys.txt";
             generateKey = true;
        };
        # gnupg.home = lib.mkIf config.programs.gpg.enable config.programs.gpg.homedir;
    
        defaultSopsFile = ../../../secrets/users/wamu-m.yaml;
        validateSopsFiles = false;

        secrets = {
            "ssh/priv_key" = {
                path = "${config.home.homeDirectory}/.ssh/user";
                mode = "0600"; # Optional: restricts file permissions to wamu-m only
            };
            "ssh/pub_key" = {
                path = "${config.home.homeDirectory}/.ssh/user.pub";
                mode = "0600"; # Optional: restricts file permissions to wamu-m only
            };
        };
    };
}
