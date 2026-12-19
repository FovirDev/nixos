{ ... }: {
  virtualisation.oci-containers.containers."pds" = {
    image = "ghcr.io/bluesky-social/pds:0.4";
    volumes = [ "pds:/pds" ];
    ports = [ "127.0.0.1:1219:3000" ];
    environment = import ../values/pds-env.nix;
  };
}
