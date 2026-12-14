// typst.toml manifest in package directory:
// [package]
// name = "hello-demo"
// version = "0.1.0"
// entrypoint = "lib.typ"
//
// Compile with built-in package resolution: typst compile main.typ
#import "@local/hello-demo:0.1.0": greeting

#greeting("Ada")
