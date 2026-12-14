// Package manifest in `mops.toml` managed with Mops:
//   [package]
//   name = "hello-demo"
//   version = "0.1.0"
//   [dependencies]
//   base = "0.14.0"
// Build with: `mops build` (or `dfx build`)
module {
  public let packageName : Text = "hello-demo";

  public func status() : Text {
    packageName # " built cleanly"
  };
};
