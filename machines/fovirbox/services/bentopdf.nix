{ ... }: {
  virtualisation.oci-containers.containers."bentopdf" = {
    pull = "newer";
    image = "ghcr.io/alam00000/bentopdf-simple:latest";
    ports = [ "127.0.0.1:3719:8080" ];
  };
}
