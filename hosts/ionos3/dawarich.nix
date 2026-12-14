{
  config,
  lib,
  pkgs,
  ...
}:
let
  url = "dawarich.finkelmann.net";
in
{
  services.nginx = {
    enable = true;

    recommendedTlsSettings = true;
    recommendedOptimisation = true;
    recommendedGzipSettings = true;
    recommendedProxySettings = true;

    virtualHosts = {
      ${url} = {
        enableACME = true;
        forceSSL = true;
        locations."/" = {
          proxyPass = "http://127.0.0.1:${toString config.services.dawarich.webPort}";
          proxyWebsockets = true;
        };
      };
    };
  };
  services.dawarich = {
    enable = true;
    localDomain = url;
    configureNginx = false;
  };
}
