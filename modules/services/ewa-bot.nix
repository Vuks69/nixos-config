{ config, ... }:
let

in
{
  age.secrets.ewa_bot_token.file = ../../secrets/ewa_bot/token.age;

  services."ewa-bot" = {
    enable = true;
    telemetry = true;
    botTokenFile = config.age.secrets.ewa_bot_token.path;
  };
}
