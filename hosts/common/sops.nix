{ pkgs, inputs, config, ...}:
{
    imports = [
        inputs.sops-nix.nixosModules.sops
    ];
    environment.systemPackages = with pkgs; [
        sops
    ];

    environment.variables = {
        SOPS_AGE_KEY_FILE = config.sops.age.keyFile;
    };

    security.sudo.extraConfig = ''
        Defaults env_keep += "SOPS_AGE_KEY_FILE"
    '';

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
