{
  description = "Run PETAFAB on Linux RDNA-1 with an isolated DirectMesh Vulkan driver";

  inputs.nixpkgs.url = "github:nixos/nixpkgs/nixos-26.05";

  outputs = { nixpkgs, ... }: let
    system = "x86_64-linux";
    pkgs = import nixpkgs {
      inherit system;
      config.allowUnfree = true;
    };
    launcher = pkgs.callPackage ./default.nix { };
  in {
    packages.${system} = {
      default = launcher;
      petafab-directmesh = launcher;
    };

    devShells.${system}.default = pkgs.mkShellNoCC {
      packages = [ launcher ];
    };
  };
}
