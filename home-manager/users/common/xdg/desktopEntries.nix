{
  xdg = {
    desktopEntries = {
      yazi = {
        name = "Yazi";
        exec = ''kitty --title="filePicker" -e yazi %u'';
        terminal = false;
        mimeType = [ "inode/directory" ];
      };
      yazi-archive = {
        name = "Yazi";
        exec = "kitty -e yazi %f";
        terminal = false;
        mimeType = [ 
          "application/zip"
          "application/x-tar"
          "application/gzip"
          "application/x-bzip2"
          "application/x-xz"
          "application/zstd"
          "application/x-7z-compressed"
          "application/vnd.rar"
        ];
      };

      ouch-extract = {
        name = "Extract with Ouch";
        exec = ''ouch d -y %f'';
        terminal = false; # Handled explicitly via alacritty -e above
        mimeType = [
          "application/zip"
          "application/x-tar"
          "application/gzip"
          "application/x-bzip2"
          "application/x-xz"
          "application/zstd"
          "application/x-7z-compressed"
          "application/vnd.rar"
        ];
      };
    };
  };
}
