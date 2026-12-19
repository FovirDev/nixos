{ ... }: {
  home.file = {
    ".gitignore".text = ''
      fovir-*
    '';
    ".config/git/allowed_signers".text = import ../../../values/allowed_signers.nix;
  };

  programs = {
    git = {
      enable = true;

      settings = {
        commit.gpgsign = true;
        core.excludesFile = "~/.gitignore";
        diff.algorithm = "histogram";
        format.signoff = true;
        gpg = {
          ssh.allowedSignersFile = "~/.config/git/allowed_signers";
          format = "ssh";
        };
        init.defaultBranch = "main";
        pull.rebase = true;
        push = {
          autoSetupRemote = true;
          default = "current";
        };
        rebase.autoStash = true;
        rerere.enabled = false;
        tag.gpgSign = true;
        user = import ../../../values/git-user.nix;
      };
    };

    lazygit.enable = true;

    gh = {
      enable = true;

      settings.git_protocol = "ssh";
    };
  };
}
