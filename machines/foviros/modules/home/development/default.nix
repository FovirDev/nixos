{ ... }: {
  imports = [
    # ./llama-cpp.nix
    # ./neovide.nix
    # ./sui.nix
    # ./vscodium.nix
    ./android.nix
    ./cloudflared.nix
    ./dconf.nix
    ./delta.nix
    ./formatters.nix
    ./git.nix
    ./just.nix
    ./lang
    ./litecli.nix
    ./live-server.nix
    ./mcp.nix
    ./net.nix
    ./nixvim
    ./opencode.nix
    ./podman-compose.nix
    ./runner.nix
    ./tangled.nix
    ./usbutils.nix
    ./wakatime.nix
    ./zellij.nix
  ];
}
