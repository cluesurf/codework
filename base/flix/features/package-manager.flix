// Minimal Flix package manifest (flix.toml) for "hello-demo":
// [package]
// name        = "hello-demo"
// description = "Minimal Flix package"
// version     = "0.1.0"
// flix        = "0.55.0"
// Build and run with: flix build && flix run
def main(): Unit \ IO =
    println("hello-demo")
