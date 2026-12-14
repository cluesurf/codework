# Project.toml:
# [deps]
# HelperLib = "12345678-1234-5678-1234-567812345678"
# [compat]
# HelperLib = "^1.0"
#
# Manifest.toml pins exact version and git-tree-sha1 checksum:
# julia --project=. -e 'using Pkg; Pkg.resolve(); Pkg.instantiate()'

using Pkg

constraint = Pkg.Types.semver_spec("^1.0")
println("1.4.2 satisfies ^1.0 -> ", v"1.4.2" in constraint)
println("2.0.0 satisfies ^1.0 -> ", v"2.0.0" in constraint)
