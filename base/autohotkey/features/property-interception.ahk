#Requires AutoHotkey v2.0

class AccessProxy {
    __New(target, accessedKeys) {
        this.DefineProp("target", { Value: target })
        this.DefineProp("accessedKeys", { Value: accessedKeys })
    }

    __Get(key, params) {
        this.accessedKeys.Push(key)
        return this.target.HasOwnProp(key) ? this.target.%key% : "missing:" key
    }
}

accessedKeys := []
proxy := AccessProxy({ host: "db" }, accessedKeys)
host := proxy.host ; "db"
port := proxy.port ; "missing:port"
