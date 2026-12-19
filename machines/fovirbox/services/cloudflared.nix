{ ... }: {
  virtualisation.oci-containers.containers."cloudflared" = {
    image = "docker.io/cloudflare/cloudflared:latest";
    pull = "always";
    cmd = [
      "tunnel"
      "--no-autoupdate"
      "run"
    ];
    environment = import ../values/cloudflared-env.nix;
  };
}
