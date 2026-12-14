# Build and run the declared native target via: bazel build //:greet-cli
def greet_cli_target(name = "greet-cli", srcs = None):
    native.cc_binary(
        name = name,
        srcs = srcs if srcs != None else ["main.cc"],
        copts = ["-O2", "-Wall"],
    )
