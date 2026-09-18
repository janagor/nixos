{ config, ... }:

{
  programs.firefox = {
    enable = true;
    configPath = "${config.xdg.configHome}/mozilla/firefox";
    policies = {
      WebsiteFilter = {
        Block = [
          # "*://*.youtube.com/*"
          # "*://youtube.com/*"
          # "*://youtu.be/*"
        ];
      };
      ExtensionSettings = {
        "rudolf.fernandes@gmail.com" = {
          install_url = "https://addons.mozilla.org/firefox/downloads/latest/limit-tabs/latest.xpi";
          installation_mode = "force_installed";
        };
      };
    };
    profiles.default = {
      id = 0;
      isDefault = true;
      # Keep the existing on-disk profile instead of creating a new empty one.
      path = "7k5jf767.default";
      search = {
        default = "ddg";
        privateDefault = "ddg";
        force = true;
        order = [
          "ddg"
          "google"
        ];
      };
    };
  };
}
