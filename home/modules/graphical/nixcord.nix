{
  programs.nixcord = {
    enable = true;
    equibop.enable = true;
    discord.enable = false;
    config = {
      plugins = {
        biggerStreamPreview.enable = true;
        callTimer.enable = true;
        experiments.enable = true;
        fixSpotifyEmbeds.enable = true;
        fixYoutubeEmbeds.enable = true;
        forceOwnerCrown.enable = true;
        gameActivityToggle.enable = true;
        permissionsViewer.enable = true;
        serverInfo.enable = true;
        silentTyping.enable = true;
        spotifyCrack.enable = true;
        typingIndicator.enable = true;
        validReply.enable = true;
        validUser.enable = true;
        voiceChatDoubleClick.enable = true;
        voiceMessages.enable = true;
        volumeBooster.enable = true;
        webKeybinds.enable = true;
        webScreenShareFixes.enable = true;
        youtubeAdblock.enable = true;
        mediaPlaybackSpeed.enable = true;
        pinIcon.enable = true;
        statusWhileActive = {
          enable = true;
          statusToSet = "online";
        };
      };
    };
  };
}
