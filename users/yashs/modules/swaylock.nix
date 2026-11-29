{ ... }:

{
  programs.swaylock = {
    enable = true;

    settings = {
      color = "1d2021";

      indicator-radius = 52;
      indicator-thickness = 6;
      indicator-idle-visible = true;

      inside-color = "1d2021";
      ring-color = "689d6a";
      text-color = "ebdbb2";
      line-color = "000000";

      # Cleared field
      inside-clear-color = "1d2021";
      ring-clear-color = "a89984";
      text-clear-color = "a89984";
      line-clear-color = "000000";

      # Verifying
      inside-ver-color = "1d2021";
      ring-ver-color = "d79921";
      text-ver-color = "ebdbb2";
      line-ver-color = "000000";

      # Wrong password
      inside-wrong-color = "282828";
      ring-wrong-color = "cc241d";
      text-wrong-color = "fbf1c7";
      line-wrong-color = "000000";

      # Caps Lock
      inside-caps-lock-color = "1d2021";
      ring-caps-lock-color = "d79921";
      text-caps-lock-color = "d79921";
      caps-lock-key-hl-color = "d79921";
      caps-lock-bs-hl-color = "d79921";

      key-hl-color = "a89984";
      bs-hl-color = "cc241d";
      separator-color = "1d2021";

      font = "monospace";
      font-size = 17;

      layout-bg-color = "282828";
      layout-border-color = "504945";
      layout-text-color = "d5c4a1";

      ignore-empty-password = true;
      show-failed-attempts = true;
      daemonize = true;
    };
  };
}   
