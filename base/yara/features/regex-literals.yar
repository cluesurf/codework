rule SemanticVersionLiteral
{
    strings:
        $semver = /^[0-9]+\.[0-9]+\.[0-9]+$/
    condition:
        // Matches "1.4.2" and rejects "v1.4"
        $semver
}
