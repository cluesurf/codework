class RecordProxy
    target = [:host = "db"]
    accessedKeys = []
    func getProp(key)
        add(accessedKeys, key)
        if target[key] != NULL
            return target[key]
        ok
        return "missing:" + key

proxy = new RecordProxy
see proxy.getProp(:host) + nl
see proxy.getProp(:port) + nl
see proxy.accessedKeys
