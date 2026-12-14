# Fixed-output fetches verify the cryptographic SHA-256 digest before importing.
# Any modification to the target content aborts evaluation with a hash mismatch.
let
  loadVerified =
    url: expectedSha256:
    import (
      builtins.fetchurl {
        inherit url;
        sha256 = expectedSha256;
      }
    );
  sampleHash = builtins.hashString "sha256" "42";
in
{
  inherit loadVerified sampleHash;
}
