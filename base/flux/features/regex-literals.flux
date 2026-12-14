import "array"

semver = /^[0-9]+\.[0-9]+\.[0-9]+$/

array.from(rows: [
    { sample: "1.4.2", valid: "1.4.2" =~ semver },
    { sample: "v1.4", valid: "v1.4" =~ semver },
]) |> yield(name: "semver_check")
