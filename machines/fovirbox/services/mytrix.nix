{ ... }: {
  virtualisation.oci-containers.containers."mytrix" = {
    image = "ghcr.io/fovirdev/mytrix:latest";

    environment = import ../values/mytrix-env.nix;
    pull = "newer";
    volumes = [ "mytrix:/data" ];
  };
}
