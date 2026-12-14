// Compile deterministically to WebAssembly across separate directories:
//   moc -c --release reproducible-deterministic-binaries.mo -o build_dir_1/hello.wasm
//   moc -c --release reproducible-deterministic-binaries.mo -o build_dir_2/hello.wasm
// Comparing `sha256sum` confirms both `.wasm` outputs are bit-for-bit identical.
actor Hello {
  public query func greeting() : async Text {
    "Hello, Ada!"
  };
};
