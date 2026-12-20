{
  description = "Bacon's NixOS & Home Manager Configuration";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-26.05";

    home-manager.url = "github:nix-community/home-manager/release-26.05";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";

    sops-nix.url = "github:Mic92/sops-nix/13616fff713a9f94055c66f15687ebdc17a335df";
    sops-nix.inputs.nixpkgs.follows = "nixpkgs";

    nixos-hardware.url = "github:nixos/nixos-hardware/master";

    disko.url = "github:nix-community/disko";
    disko.inputs.nixpkgs.follows = "nixpkgs";

    nixvim.url = "github:nix-community/nixvim/nixos-26.05";
    nixvim.inputs.nixpkgs.follows = "nixpkgs";

    treefmt-nix.url = "github:numtide/treefmt-nix";
    treefmt-nix.inputs.nixpkgs.follows = "nixpkgs";

    colmena.url = "github:zhaofengli/colmena";
  };

  outputs =
    {
      self,
      nixpkgs,
      disko,
      colmena,
      treefmt-nix,
      ...
    }@inputs:
    let
      inherit (self) outputs;
      system = "x86_64-linux";
      pkgs = import nixpkgs { inherit system; };

      # https://nixos.wiki/wiki/FAQ/When_do_I_update_stateVersion
      stateVersion = "26.05";
      helper = import ./lib { inherit inputs outputs stateVersion; };

      treefmtEval = (treefmt-nix.lib.evalModule pkgs) ./treefmt;
    in
    {
      homeConfigurations = {
        "bacon@tethys" = helper.makeHome {
          hostname = "tethys";
          username = "bacon";
          desktop = true;
        };

        "bacon@tarvos" = helper.makeHome {
          hostname = "tarvos";
          username = "bacon";
          desktop = true;
        };

        "bacon@skoll" = helper.makeHome {
          hostname = "skoll";
          username = "bacon";
        };

        "bacon@hyperion" = helper.makeHome {
          hostname = "hyperion";
          username = "bacon";
        };

        "bacon@phoebe" = helper.makeHome {
          hostname = "phoebe";
          username = "bacon";
        };

        "bacon@aitne" = helper.makeHome {
          hostname = "aitne";
          username = "bacon";
        };

        "bacon@callisto" = helper.makeHome {
          hostname = "callisto";
          username = "bacon";
        };
        "bacon@mneme" = helper.makeHome {
          hostname = "mneme";
          username = "bacon";
        };
        "bacon@eukelade" = helper.makeHome {
          hostname = "eukelade";
          username = "bacon";
        };
        "bacon@harpalyke" = helper.makeHome {
          hostname = "harpalyke";
          username = "bacon";
        };
        "bacon@kore" = helper.makeHome {
          hostname = "kore";
          username = "bacon";
        };
        "bacon@iocaste" = helper.makeHome {
          hostname = "iocaste";
          username = "bacon";
        };

        "bacon@jupiter" = helper.makeHome {
          hostname = "jupiter";
          username = "bacon";
        };

        "bkfreier" = helper.makeHome {
          hostname = "deimos.it.mtu.edu";
          username = "bkfreier";
          desktop = true;
        };
      };

      nixosConfigurations = {
        tethys = helper.makeNixOS {
          hostname = "tethys";
          desktop = true;
        };

        tarvos = helper.makeNixOS {
          hostname = "tarvos";
          desktop = true;
        };

        hyperion = helper.makeNixOS {
          hostname = "hyperion";
        };

        skoll = helper.makeNixOS {
          hostname = "skoll";
          clustered = true;
          clusterRole = "primary";
          clusterIP = "10.10.3.1";
        };

        aitne = helper.makeNixOS {
          hostname = "aitne";
          clustered = true;
          clusterRole = "node";
        };

        callisto = helper.makeNixOS {
          hostname = "callisto";
          clustered = true;
          clusterTemplate = "m73";
          clusterRole = "control";
          clusterIP = "10.10.5.1";
        };
        mneme = helper.makeNixOS {
          hostname = "mneme";
          clustered = true;
          clusterTemplate = "m73";
          clusterRole = "control";
          clusterIP = "10.10.5.2";
        };
        iocaste = helper.makeNixOS {
          hostname = "iocaste";
          clustered = true;
          clusterTemplate = "m73";
          clusterRole = "node";
          clusterIP = "10.10.5.3";
        };
        kore = helper.makeNixOS {
          hostname = "kore";
          clustered = true;
          clusterTemplate = "m73";
          clusterRole = "node";
          clusterIP = "10.10.5.4";
        };
        eukelade = helper.makeNixOS {
          hostname = "eukelade";
          clustered = true;
          clusterTemplate = "m73";
          clusterRole = "node";
          clusterIP = "10.10.5.5";
        };
        harpalyke = helper.makeNixOS {
          hostname = "harpalyke";
          clustered = true;
          clusterTemplate = "m73";
          clusterRole = "node";
          clusterIP = "10.10.5.6";
        };

        ymir = helper.makeNixOS {
          hostname = "ymir";
          clustered = true;
          clusterRole = "node";
          clusterIP = "10.10.6.1";
          netboot = true;
        };

        jupiter = helper.makeNixOS {
          hostname = "jupiter";
        };
      };

      colmenaHive = colmena.lib.makeHive {
        meta = {
          nixpkgs = pkgs;
        };

        skoll = {
          deployment.targetHost = "skoll.local";
          deployment.targetUser = "bacon";
          nixosConfiguration = self.nixosConfigurations.skoll;
        };

        aitne = {
          deployment.targetHost = "aitne.local";
          deployment.targetUser = "bacon";
          nixosConfiguration = self.nixosConfigurations.aitne;
        };

        callisto = {
          deployment.targetHost = "callisto.local";
          deployment.targetUser = "bacon";
          nixosConfiguration = self.nixosConfigurations.callisto;
        };

        mneme = {
          deployment.targetHost = "mneme.local";
          deployment.targetUser = "bacon";
          nixosConfiguration = self.nixosConfigurations.mneme;
        };

        eukelade = {
          deployment.targetHost = "eukelade.local";
          deployment.targetUser = "bacon";
          nixosConfiguration = self.nixosConfigurations.eukelade;
        };

        harpalyke = {
          deployment.targetHost = "harpalyke.local";
          deployment.targetUser = "bacon";
          nixosConfiguration = self.nixosConfigurations.harpalyke;
        };

        kore = {
          deployment.targetHost = "kore.local";
          deployment.targetUser = "bacon";
          nixosConfiguration = self.nixosConfigurations.kore;
        };

        iocaste = {
          deployment.targetHost = "iocaste.local";
          deployment.targetUser = "bacon";
          nixosConfiguration = self.nixosConfigurations.iocaste;
        };
      };

      formatter.${system} = treefmtEval.config.build.wrapper;

      checks.${system} = {
        formatting = treefmtEval.config.build.check self;
      };

      # TODO: could we expose this on something like "nixosConfigurations.ymir.netboot"?
      packages.${system}.netboot = {
        ymir = {
          kernel = self.nixosConfigurations.ymir.config.system.build.kernel;
          initrd = self.nixosConfigurations.ymir.config.system.build.netbootRamdisk;
          ipxe = self.nixosConfigurations.ymir.config.system.build.netbootIpxeScript;
        };
      };

      nixosModules = import ./modules/nixos;
      homeModules = import ./modules/home;
    };
}
