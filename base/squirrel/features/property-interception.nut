local target = { host = "db" };
local accessedKeys = [];
local proxy = {};

proxy.setdelegate({
    function _get(key) {
        accessedKeys.append(key);
        return (key in target) ? target[key] : "missing:" + key;
    }
});

print(proxy.host + ", " + proxy.port + " keys=" + accessedKeys.len() + "\n");
