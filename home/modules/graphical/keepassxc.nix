{
  programs.keepassxc = {
    enable = true;
    settings = {
      General = {
        SingleInstance = true;
        OpenPreviousDatabasesOnStartup = true;
        BackupBeforeSave = true;
        MinimizeOnCopy = true;
      };
      GUI = {
        ShowTrayIcon = true;
        MinimizeToTray = true;
        MinimizeOnClose = true;
        MinimizeOnStartup = true;
        CheckForUpdates = false;
        CompactMode = true;
        ApplicationTheme = "dark";
      };
      Security = {
        QuickUnlock = false;
        ClearClipboard = true;
        ClearClipboardTimeout = 15;
        LockDatabaseIdle = true;
        LockDatabaseIdleSeconds = 900;
        LockDatabaseScreenLock = true;
      };
      Browser = {
        Enabled = true;
        UpdateBinaryPath = false;
        BestMatchOnly = true;
        ShowNotification = false;
      };
    };
  };
}
