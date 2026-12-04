# modules/ File Placement

Each nix module file should be named after the program that it installs/configures, it can then be put into the relevant categories using directories.

For instance: 
- thunderbird, the email client => `./messaging/email/thunderbird.nix` It doesn't go directly into messaging because there are other messaging protocols (such as matrix)
- python, the programing language => `./coding/language/python.nix` It doesn't go directly into programming because there are also editors and there is also git 
- git, the version control system => `./coding/git.nix` It could go into a versioncontrol folder but I can't imagine ever using any other version control system. If I ever do then a folder will be added.

