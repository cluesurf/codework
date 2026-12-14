# Starlark language servers (starpls / bzl lsp) provide hover signatures and
# go-to-definition directly to greet below.
def greet(name):
    return "Hello, " + name + "!"

print(greet("Ada"))
