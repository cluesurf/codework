// Groovy's Elvis operator (?:) falls back on any Groovy-falsy value (including 0);
// check != null explicitly when 0 must be preserved while replacing null with 30.
int resolveTimeout(Integer configured) {
    return configured != null ? configured : 30
}

String resolveRegion(String configured) {
    return configured ?: 'us-west'
}

assert resolveTimeout(null) == 30
assert resolveTimeout(0) == 0
assert resolveTimeout(10) == 10
assert resolveRegion(null) == 'us-west'
println([resolveTimeout(null), resolveTimeout(0), resolveTimeout(10)])
