{lib,...}:{
xdg = {
  mime = {
    enable = true;
  };
  mimeApps = {
    enable = true;
    defaultApplications = lib.mkForce
    {
      "inode/directory" = ["yazi.desktop"];

      "application/vnd.oasis.opendocument.text" = ["libreoffice-writer.desktop"];
      "application/vnd.oasis.opendocument.presentation" = ["libreoffice-impress.desktop"];
      "application/vnd.ms-excel" = ["libreoffice-calc.desktop"];
      "application/vnd.ms-word" = ["libreoffice-writer.desktop"];
      "application/vnd.ms-powerpoint" = ["libreoffice-impress.desktop"];
      "application/vnd.oasis.opendocument.spreadsheet" = ["libreoffice-calc.desktop"];
      "application/pdf" = ["floorp.desktop"];
      "application/zip" = ["yazi-archive.desktop"];
      "application/typescript" = ["neovide.desktop"];
      "application/x-powershell" = ["neovide.desktop"];

      "image/png" = ["swayimg.desktop"];
      "image/jpeg" = ["swayimg.desktop"];
      "image/webp" = ["swayimg.desktop"];
      "image/gif" = ["swayimg.desktop"];

      "audio/mpeg" = ["vlc.desktop"];
      "audio/flac" = ["vlc.desktop"];

      "video/mp4" = ["vlc.desktop"];
      "video/webm" = ["vlc.desktop"];

      "text/html" = ["floorp.desktop" "neovide.desktop"];
      "text/plain" = ["neovide.desktop"];
      "text/markdown" = ["neovide.desktop"];
      "text/json" = ["neovide.desktop"];
      "text/x-python" = ["neovide.desktop"];
      "text/xml" = ["neovide.desktop"];
      "text/x-lua" = ["neovide.desktop"];
      "text/x-nix" = ["neovide.desktop"];
      "text/x-shellscipt" = ["kitty.desktop"];

      "x-scheme-handler/http" = ["floorp.desktop"];
      "x-scheme-handler/https" = ["floorp.desktop"];
      "x-scheme-handler/mailto" = ["thunderbird.desktop"];
      "x-scheme-handler/discord" = ["discord.desktop"];
    };
 };
};
}

