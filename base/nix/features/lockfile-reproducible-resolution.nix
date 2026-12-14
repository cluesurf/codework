# Generate flake.lock with `nix flake lock` and build pinned revisions with:
# nix build --offline --no-update-lock-file
{
  description = "Pinned dependency resolution via flake.lock";
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-24.11";
    helper-lib.url = "github:example/helper-lib/v1.0.0";
  };
  outputs =
    { self, nixpkgs, helper-lib }:
    {
      pinnedRevision = helper-lib.rev or "locked";
    };
}
