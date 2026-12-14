# Run Bazel's official static linter: buildifier --lint=warn main.bzl
# Flags unused bindings (like `temp = 5`) and redundant comparisons (`flag == True`).
def is_enabled(flag):
    return bool(flag)

print(is_enabled(True))  # True
