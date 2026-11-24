{inputs,...}:{
  imports = [
    inputs.nixcord.homeModules.nixcord
  ];
  programs.nixcord = {
    enable = true;
    discord.vencord.enable = true;
    config = {
      plugins = {
        gameActivityToggle.enable = true;
        gifProviderSwitcher.enable = true;
        mutualGroupDms.enable = true;
        openInApp.enable = true;
        pinDms.enable = true;
        readAllNotificationsButton.enable = true;
        relationshipNotifier.enable = true;
        reverseImageSearch.enable = true;
        shikiCodeblocks.enable = true;
        showConnections.enable = true;
        spotifyControls.enable = true;
        spotifyCrack.enable = true;
        spotifyShareCommands.enable = true;
        stickerPaste.enable = true;
        typingIndicator.enable = true;
        typingTweaks.enable = true;
        userVoiceShow.enable = true;
        vencordToolbox.enable = true;
        viewIcons.enable = true;
        voiceMessages.enable = true;
        volumeBooster.enable = true;
        whoReacted.enable = true;
      };

    };
#config.useQuickCss = true;
#  quickCss = ''
#    :root, .theme-dark, .theme-light {
#      --background-primary: rgba(20, 20, 25, 0.65) !important;
#      --background-secondary: rgba(15, 15, 20, 0.55) !important;
#      --background-secondary-alt: rgba(10, 10, 15, 0.50) !important;
#      --background-tertiary: rgba(10, 10, 15, 0.45) !important;
#      --channeltextarea-background: rgba(30, 30, 35, 0.60) !important;
#    }
#    body, #app-mount {
#      background-color: transparent !important;
#    }
#  '';
    
  };

}
