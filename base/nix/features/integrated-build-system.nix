# Build target with: nix-build integrated-build-system.nix
{ pkgs ? import <nixpkgs> { } }:
pkgs.stdenv.mkDerivation {
  pname = "greet-cli";
  version = "1.0.0";
  dontUnpack = true;
  installPhase = ''
    mkdir -p $out/bin
    cat > $out/bin/greet-cli <<'EOF'
    #!/bin/sh
    echo "Hello, Ada!"
    EOF
    chmod +x $out/bin/greet-cli
  '';
}
