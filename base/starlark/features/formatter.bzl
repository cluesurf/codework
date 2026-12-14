# Format deterministically into canonical Bazel Starlark style: buildifier main.bzl
def greet(name):
    return "Hello, " + name + "!"

print(greet("Ada"))
