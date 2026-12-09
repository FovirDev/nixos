{ ... }: {
  virtualisation.virtualbox = {
    host = {
      enable = true;

      enableKvm = false;
      addNetworkInterface = true;
    };
    guest = {
      enable = true;
      clipboard = true;
      dragAndDrop = true;
    };
  };
}
