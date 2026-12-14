import groovy.transform.Field

@Field Map<String, Integer> ports = [http: 80, https: 443, ssh: 22]

int lookupPort(String service) {
    return ports[service]
}

assert lookupPort('https') == 443
assert lookupPort('ssh') == 22
println([lookupPort('https'), lookupPort('ssh')])
