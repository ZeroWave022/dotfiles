{ ... }:

{
  home.file.".config/winapps/winapps.conf" = {
    source = ../../../../configs/winapps.conf;
  };

  home.file.".config/winapps/compose.yaml" = {
    source = ../../../../containers/windows/docker-compose.yml;
  };
}
