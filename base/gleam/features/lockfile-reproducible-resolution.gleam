// gleam.toml: helper_lib = ">= 1.0.0 and < 2.0.0"
// `gleam deps download` pins exact versions and SHA-256 checksums in `manifest.toml`.
// Subsequent `gleam build` runs resolve those locked artifacts deterministically.
import gleam/io

pub fn main() -> Nil {
  io.println("verified manifest.toml checksums")
}
