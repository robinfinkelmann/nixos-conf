{
  config,
  lib,
  pkgs,
  ...
}:
{
  age.secrets.forgejo-runner-codeberg-token.rekeyFile =
    ./codeberg-token.age;

  services.forgejo-runner = {
    package = pkgs.forgejo-runner;
    instances.codeberg = {
      enable = true;
      runtimes.host = true;
      settings.runner.labels = [
        "lix-2.96.0:docker://git.lix.systems/lix-project/lix@sha256:7207ddd164e0ff273fdaa321f68c6493827e02e7dd3ddb51880abf38f7c5a790"
        "ubuntu-latest:docker://node:lts"
      ];
      secrets.server.connections."forgejo".token_url = config.age.secrets.forgejo-runner-codeberg-token.path;
      settings.server.connections.forgejo = {
        url = "https://codeberg.org"; # Forgejo Instance URL
        uuid = "aabb4152-5ef4-46a3-8174-7c0930074d7f"; # UUID of forgejo runner instance
      };
    };
  };
}
