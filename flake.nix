{
  description = "h's system configuration";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-26.05-darwin";

    nix-darwin.url = "github:nix-darwin/nix-darwin/nix-darwin-26.05";
    nix-darwin.inputs.nixpkgs.follows = "nixpkgs";

    home-manager.url = "github:nix-community/home-manager/release-26.05";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";
  };

  outputs =
    {
      self,
      nixpkgs,
      nix-darwin,
      home-manager,
    }@inputs:
    let
      mkSystem = import ./lib/mksystem.nix { inherit inputs; };

      # Named by each machine's hostname, which darwin-rebuild and nixos-rebuild
      # pick when given no name; file is the machine's file in machines/
      machines = {
        mac = {
          file = "macbook-pro-m2-max";
          system = "aarch64-darwin";
          user = "h";
          model = "Mac14,5";
        };
        utm = {
          file = "mac-utm";
          system = "aarch64-darwin";
          user = "h";
          model = "VirtualMac2,1";
        };
      };

      isDarwin = machine: nixpkgs.lib.hasSuffix "-darwin" machine.system;
      mkMachine =
        hostname: machine:
        mkSystem machine.file {
          inherit hostname;
          inherit (machine) system user model;
          darwin = isDarwin machine;
        };
      machinesWhere =
        predicate: builtins.mapAttrs mkMachine (nixpkgs.lib.filterAttrs (_: predicate) machines);
    in
    {
      formatter.aarch64-darwin = nixpkgs.legacyPackages.aarch64-darwin.nixfmt-tree;

      darwinConfigurations = machinesWhere isDarwin;
      nixosConfigurations = machinesWhere (machine: !isDarwin machine);
    };
}
