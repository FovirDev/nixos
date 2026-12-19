{ ... }: {
  virtualisation.oci-containers.containers."knot" = {
    image = "atcr.io/tangled.org/knot:latest";
    environment = import ../values/knot-env.nix;
    ports = [
      "2222:2222"
      "127.0.0.1:5555:5555"
    ];
    volumes = [
      "knot-repos:/data/repos"
      "knot-secrets:/data/secrets"
      "knot-ssh:/data/ssh"
      "kont-lfs:/data/lfs"
    ];
  };
}
