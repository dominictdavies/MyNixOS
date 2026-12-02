# WireGuard (https://wiki.nixos.org/wiki/WireGuard)
{ lib, my, ... }:
let
  interface = "wg0";
  port = 51820;
  keyFile = "/etc/secrets/wireguard.key";
  relayIp = "10.100.0.1";
  serverIp = "10.100.0.2";

  # Valheim's game and query ports
  forwardedUdpPorts = {
    from = 2456;
    to = 2457;
  };
in
{
  # Public entry point, forwarding game traffic through the tunnel to the server
  flake.nixosModules.wireguard-relay = {
    networking = {
      firewall.allowedUDPPorts = [ port ];

      wireguard.interfaces.${interface} = {
        ips = [ "${relayIp}/24" ];
        listenPort = port;
        privateKeyFile = keyFile;
        generatePrivateKeyFile = true;
        peers = lib.optional (my.hosts.server.wireguardKey != null) {
          publicKey = my.hosts.server.wireguardKey;
          allowedIPs = [ "${serverIp}/32" ];
        };
      };

      nat = {
        enable = true;

        forwardPorts = [
          {
            proto = "udp";
            sourcePort = "${toString forwardedUdpPorts.from}:${toString forwardedUdpPorts.to}";
            destination = "${serverIp}:${toString forwardedUdpPorts.from}-${toString forwardedUdpPorts.to}";
          }
        ];

        # Send forwarded traffic from the relay's tunnel address, so the server's replies return through the tunnel
        extraCommands = "iptables -w -t nat -A nixos-nat-post -o ${interface} -j MASQUERADE";
      };
    };
  };

  # Tunnel from the server to the relay, accepting only the forwarded game traffic
  flake.nixosModules.wireguard-server = {
    networking = {
      firewall.interfaces.${interface}.allowedUDPPortRanges = [ forwardedUdpPorts ];

      wireguard.interfaces.${interface} = {
        ips = [ "${serverIp}/24" ];
        privateKeyFile = keyFile;
        generatePrivateKeyFile = true;

        # The server is behind NAT, so it connects out to the relay and keeps the tunnel open
        peers = lib.optional (my.hosts.relay.wireguardKey != null) {
          publicKey = my.hosts.relay.wireguardKey;
          allowedIPs = [ "${relayIp}/32" ];
          endpoint = "${my.hosts.relay.publicDomain}:${toString port}";
          persistentKeepalive = 25;
          dynamicEndpointRefreshSeconds = 300;
        };
      };
    };
  };
}
