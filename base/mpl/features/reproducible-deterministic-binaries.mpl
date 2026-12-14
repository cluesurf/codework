// Build 1: mplc build --reproducible /build/a/hello.mpl -o /build/a/hello
// Build 2: mplc build --reproducible /build/b/hello.mpl -o /build/b/hello
// Both artifacts produce identical SHA-256 digests.
project ReproducibleHello {
  deterministic = true;
}

print("Hello, Ada!");
