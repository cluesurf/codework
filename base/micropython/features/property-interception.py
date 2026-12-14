class RecordProxy:
    def __init__(self, target):
        self._target = target
        self.accessed_keys = []

    def __getattr__(self, name):
        self.accessed_keys.append(name)
        if name in self._target:
            return self._target[name]
        return f"missing:{name}"


proxy = RecordProxy({"host": "db"})
print(proxy.host, proxy.accessed_keys)
print(proxy.port, proxy.accessed_keys)
