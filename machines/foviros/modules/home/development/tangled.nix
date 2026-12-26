{ pkgs, ... }: {
  home.packages = with pkgs.unstable; [ tangled-cli ];
}
