import groovy.transform.Field

@Field def semver = ~/^\d+\.\d+\.\d+$/

boolean matches(String text) {
    return text ==~ semver
}

assert matches('1.4.2')
assert !matches('v1.4')
println([matches('1.4.2'), matches('v1.4')])
