# Verify bit-for-bit identical build outputs with: nix-build --check
{ pkgs ? import <nixpkgs> { } }:
pkgs.stdenv.mkDerivation {
  pname = "hello";
  version = "1.0.0";
  dontUnpack = true;
  SOURCE_DATE_EPOCH = "1";
  installPhase = ''
    mkdir -p $out/bin
    printf '#!/bin/sh\necho "Hello, Ada!"\n' > $out/bin/hello
    chmod 0755 $out/bin/hello
  '';
}
