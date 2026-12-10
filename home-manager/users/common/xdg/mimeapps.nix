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
      "application/typescript" = ["nvim.desktop"];
      "application/x-powershell" = ["nvim.desktop"];

      "image/png" = ["swayimg.desktop"];
      "image/jpeg" = ["swayimg.desktop"];
      "image/webp" = ["swayimg.desktop"];
      "image/gif" = ["swayimg.desktop"];

      "audio/mpeg" = ["vlc.desktop"];
      "audio/flac" = ["vlc.desktop"];

      "video/mp4" = ["vlc.desktop"];
      "video/webm" = ["vlc.desktop"];

      "text/html" = ["floorp.desktop" "nvim.desktop"];
      "text/plain" = ["nvim.desktop"];
      "text/markdown" = ["nvim.desktop"];
      "text/json" = ["nvim.desktop"];
      "text/x-python" = ["nvim.desktop"];
      "text/xml" = ["nvim.desktop"];
      "text/x-lua" = ["nvim.desktop"];
      "text/x-nix" = ["nvim.desktop"];
      "text/x-shellscipt" = ["kitty.desktop"];

      "x-scheme-handler/http" = ["floorp.desktop"];
      "x-scheme-handler/https" = ["floorp.desktop"];
      "x-scheme-handler/mailto" = ["thunderbird.desktop"];
      "x-scheme-handler/discord" = ["discord.desktop"];
    };
 };
};
}

