class DynamicProxy {
    Object methodMissing(String methodName, Object args) {
        String joined = (args as List).join(', ')
        return "called:${methodName}(${joined})"
    }
}

def proxy = new DynamicProxy()
assert proxy.fetchUser(42) == 'called:fetchUser(42)'
assert proxy.ping() == 'called:ping()'
println([proxy.fetchUser(42), proxy.ping()])
