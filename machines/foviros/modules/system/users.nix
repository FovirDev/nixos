{
  config,
  inputs,
  pkgs,
  ...
}:
{
  home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;
    extraSpecialArgs = {
      inherit (config.networking) hostName;
      inherit inputs;
    };
    users.fovir = {
      home = {
        homeDirectory = "/home/fovir";
        stateVersion = "26.11";
        username = "fovir";
      };
      imports = [
        ../../../../modules/optional/activations.nix
        ../../../../modules/optional/mutable-files.nix
        ../home
        inputs.hermes-agent.homeManagerModules.default
        inputs.tangled.homeManagerModules.cli
      ];
    };
  };

  users = {
    extraGroups.vboxusers.members = [ "fovir" ];
    users = {
      fovir = {
        extraGroups = import ../../values/user-fovir-extra-groups.nix;
        hashedPassword = import ../../values/user-fovir-password.nix;
        homeMode = "755";
        ignoreShellProgramCheck = true;
        isNormalUser = true;
        shell = pkgs.zsh;
      };
      root = import ../../values/user-root.nix;
    };
  };
}
