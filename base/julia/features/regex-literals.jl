const SEMVER_REGEX = r"^\d+\.\d+\.\d+$"

matches_semver(text::AbstractString)::Bool = occursin(SEMVER_REGEX, text)

println("1.4.2 -> ", matches_semver("1.4.2"))
println("v1.4 -> ", matches_semver("v1.4"))
