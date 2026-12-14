class RecordingProxy {
    private final Map<String, Object> target
    private final List<String> accessedKeys = []

    RecordingProxy(Map<String, Object> target) {
        this.target = target
    }

    @Override
    Object getProperty(String key) {
        if (key == 'accessedKeys') {
            return this.@accessedKeys
        }
        this.@accessedKeys << key
        return this.@target.containsKey(key) ? this.@target[key] : "missing:${key}"
    }
}

def proxy = new RecordingProxy([host: 'db'])
assert proxy.host == 'db'
assert proxy.port == 'missing:port'
assert proxy.accessedKeys == ['host', 'port']
println([proxy.accessedKeys])
