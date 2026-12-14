// Workaround: build a standalone native machine-code binary via the Go or C++ backend:
//   dafny build --target:go --output:hello native-compilation.dfy && ./hello
method Main() {
  print "Hello, Ada!\n";
}
