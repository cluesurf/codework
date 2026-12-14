# Declared in MODULE.bazel; locked in MODULE.bazel.lock and verified with:
# bazel build --lockfile_mode=error //...
def declare_pinned_dependencies(bazel_dep_fn):
    bazel_dep_fn(name = "helper_lib", version = "1.0.0")
