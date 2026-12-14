{config, pkgs, lib, ...}:
{
imports = [ 
    # WindowManager
    ./modules/awesome.nix

    # Config
    ./modules/dotfiles.nix
    ./modules/user-config.nix

    # Terminal
    ./modules/terminal/st.nix
    ./modules/terminal/bash.nix
    ./modules/terminal/tmux.nix
    ./modules/terminal/ssh.nix

    # Games
    ./modules/games/supertuxkart.nix
    
    # Coding
    ./modules/coding/git.nix
    ./modules/coding/editors/nvim.nix
    ./modules/coding/languages # imports all of them

    # Media
    #3D
    ./modules/media/3D/slicer/orca.nix
    ./modules/media/3D/printer/pronterface.nix
    #PDF
    ./modules/media/pdf/zathura.nix
    #image
    ./modules/media/image/inkscape.nix
    #office
    ./modules/media/office/libre-office.nix

    # Browsers
    ./modules/browsers/www/firefox.nix
    ./modules/browsers/gemini/amfora.nix

    # Messaging
    ./modules/messaging/email/thunderbird.nix
    ./modules/messaging/matrix/cinny.nix

    # Social
    ./modules/social/fediverse/tuba.nix

    # OTHER STUFF
    ./modules/others/qalc.nix
    ./modules/others/opencpn.nix
    ./modules/others/bitwarden.nix
    ./modules/others/syncthing.nix

];
options = {};
config = {
    home.username = "wamu-m";
    home.homeDirectory = "/home/wamu-m";

    user-config.name = "wamu_M";
    user-config.email = "contact@wamu-m.com";
    user-config.pgpKey = "A1F226C3D73BFED11DDE9F921E2E4417F8B2D426";
    user-config.editor = "nvim";

    programs.gpg.enable = true;
    programs.gpg.homedir = "${config.xdg.dataHome}/gnupg";


    dotfiles = {
        enable = false;
        repo_url = "git@github.com:wamuM/dotfiles";
        directory = "${config.home.homeDirectory}/Dotfiles";
        update = false;
        ref = "origin/master";
        modules = ["vault"];
    };

    home.file = {};

    
    # Nothing bellow this line please
    home.stateVersion = "26.05";
    programs.home-manager.enable = true;
};
}
