// Package manifest `pkg.mk` built directly with `mk build`:
const Package = pkg.Package(
    name: "greet-cli",
    mk: "0.12",
    bins: [pkg.Bin(name: "greet-cli", root: "src", subsystem: "console")],
)
