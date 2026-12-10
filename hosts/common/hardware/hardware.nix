{pkgs,inputs,...}:{
  hardware = {

    bluetooth = {

      enable = true;
      powerOnBoot = true;
      settings = {
        General = {
          Experimental = true;
        };
      };

    };
    i2c.enable = true;
  };

  nix.settings = {
    substituters = [ "https://cache.lantian.pub/lantian" ];
    trusted-public-keys = [ "lantian:WVGO7vsRMSEN+h7Lp7kv6SAmrkEXgUGbbXm7jMDjBuQ=" ];
  };
  nixpkgs.overlays = [
    inputs.nix-cachyos-kernel.overlays.pinned
  ] ;
  # Alternatively, cachyos-latest, cachyos-bore, etc...  
  boot = {
    loader.systemd-boot.enable = true;
    loader.systemd-boot.configurationLimit = 8;
    loader.efi.canTouchEfiVariables = true;
    kernelPackages = pkgs.cachyosKernels.linuxPackages-cachyos-latest;
  };
                  }
