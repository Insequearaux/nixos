{inputs,...}:
let
  mkExtension = ex: {
    install_url = "https://addons.mozilla.org/firefox/downloads/latest/${ex}/latest.xpi";
    installation_mode = "force_installed";
    default_area = "navbar";
  };
in
{
imports = [ inputs.zen-browser.homeModules.twilight ];

  programs.zen-browser = {
    enable = true;
    setAsDefaultBrowser = true;

    profiles.default = {

      settings = {
          "zen.widget.linux.transparency" = true;
          "zen.view.sidebar-expanded" = false;

          "middlemouse.paste" = true;

          "general.autoScroll" = true;

          "browser.tabs.allow_transparent_browser" = true;
          "browser.tabs.searchclipboardfor.middleclick" = true;
      };

      sine.enable = true;
      sine.mods = [

      ];
    };

    policies = {
      #AutofillAddressEnabled = true;
      #AutofillCreditCardEnabled = false;
      DisableAppUpdate = true;
      DisableFeedbackCommands = true;
      DisableFirefoxStudies = true;
      DisablePocket = true;
      DisableTelemetry = true;
      DontCheckDefaultBrowser = true;
      #NoDefaultBookmarks = true;
      OfferToSaveLogins = true;

      EnableTrackingProtection = {
        Value = true;
        Locked = true;
        Cryptomining = true;
        Fingerprinting = true;
      };

      ExtensionSettings = builtins.mapAttrs (n: v: mkExtension v) {
#        "firefox@tampermonkey.net" = "tampermonkey";
#        "uBlock0@raymondhill.net" = "ublock-origin";
#        # Vimium
#        "{d7742d87-e61d-4b78-b8a1-b469842139fa}" = "vimium-ff";
#        # Bitwarden
#        "{446900e4-71c2-419f-a6a7-df9c091e268b}" = "bitwarden-password-manager";
      };
    };
  };
             }
