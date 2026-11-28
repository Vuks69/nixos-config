{ config, ... }:
let

in
{
  age.secrets.pen_bot_token.file = ../../secrets/pen_bot/token.age;

  services."pen-bot" = {
    enable = true;
    botTokenFile = config.age.secrets.pen_bot_token.path;
  };
}
