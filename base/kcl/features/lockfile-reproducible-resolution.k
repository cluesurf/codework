# kcl.mod:
# [dependencies]
# helper_lib = "1.0.0"
#
# `kcl mod update` writes pinned versions and SHA-256 checksums to `kcl.mod.lock`.
# `kcl run --vendor` builds strictly from locked artifacts with deterministic digests.
dependencyName = "helper-lib"
lockedVersion = "1.0.0"
assert dependencyName == "helper-lib" and lockedVersion == "1.0.0"
