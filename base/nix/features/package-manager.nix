# Build cleanly with Nix's built-in package manager: nix build
{
  description = "Minimal hello-demo package";
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-24.11";
  outputs =
    { self, nixpkgs }:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
    in
    {
      packages.${system}.default = pkgs.writeShellScriptBin "hello-demo" ''
        echo "Hello, Ada!"
      '';
    };
}
