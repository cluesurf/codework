# Modular package manifest (pixi.toml):
#   [workspace]
#   name = "hello-demo"
#   channels = ["https://conda.modular.com/max-nightly", "conda-forge"]
#   [dependencies]
#   modular = "*"
# Build with: pixi run mojo build main.mojo -o hello-demo
fn main():
    print("hello-demo built cleanly")
