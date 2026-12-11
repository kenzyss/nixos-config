{
  networking = {
    networkmanager = {
      dns = "none";
    };

    useDHCP = false;
    dhcpcd.enable = false;

    nameservers = [
      "127.0.0.1"
      "::1"
    ];

    resolvconf.useLocalResolver = true;
  };

  services.resolved.enable = false;

  services.dnscrypt-proxy = {
    enable = true;
    upstreamDefaults = false;

    settings = {
      listen_addresses = [
        "127.0.0.1:53"
        "[::1]:53"
      ];

      doh_servers = true;
      dnscrypt_servers = false;
      odoh_servers = false;

      http3 = false;
      force_tcp = false;

      ipv4_servers = true;
      ipv6_servers = false;
      block_ipv6 = false;

      server_names = [
        "cloudflare-primary"
        "cloudflare-secondary"
      ];

      static = {
        cloudflare-primary.stamp =
          "sdns://AgcAAAAAAAAABzEuMS4xLjEAEmRucy5jbG91ZGZsYXJlLmNvbQovZG5zLXF1ZXJ5";

        cloudflare-secondary.stamp =
          "sdns://AgcAAAAAAAAABzEuMC4wLjEABzEuMC4wLjEKL2Rucy1xdWVyeQ";
      };

      ignore_system_dns = true;
      bootstrap_resolvers = [];

      netprobe_timeout = 60;
      netprobe_address = "1.1.1.1:443";

      lb_strategy = "p2";
      lb_estimator = true;

      cache = true;
      cache_size = 4096;
      cache_min_ttl = 60;
      cache_max_ttl = 86400;
      cache_neg_min_ttl = 60;
      cache_neg_max_ttl = 600;

      log_level = 2;
      use_syslog = true;
    };
  };
}
