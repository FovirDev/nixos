{ lib, ... }: {
  networking = {
    useDHCP = lib.mkForce false;
    interfaces.enp6s18 = import ../values/interfaces.nix;
    defaultGateway = {
      address = import ../values/ipv4-gateway-address.nix;
      interface = "enp6s18";
    };
    defaultGateway6 = {
      address = import ../values/ipv6-gateway-address.nix;
      interface = "enp6s18";
    };
  };
}
