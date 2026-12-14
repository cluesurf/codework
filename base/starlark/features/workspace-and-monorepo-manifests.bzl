# Monorepo packages //math-lib and //app-bin share one MODULE.bazel and MODULE.bazel.lock.
# Run across both packages: bazel build //math-lib/... //app-bin/...
load("//math-lib:defs.bzl", "add")

def build_app_value():
    return add(2, 3)
