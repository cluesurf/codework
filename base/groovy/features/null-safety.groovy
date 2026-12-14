import groovy.transform.CompileStatic

@CompileStatic
Optional<String> findCity(String code) {
    return code == 'BKY' ? Optional.of('Berkeley') : Optional.<String>empty()
}

@CompileStatic
String cityOrUnknown(String code) {
    return findCity(code).orElse('unknown')
}

assert cityOrUnknown('BKY') == 'Berkeley'
assert cityOrUnknown('ZZZ') == 'unknown'
println([cityOrUnknown('BKY'), cityOrUnknown('ZZZ')])
