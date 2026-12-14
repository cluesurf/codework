class JsonBag {
    data = null;
    constructor(entries) { data = entries; }
    function _get(key) {
        return (key in data) ? data[key] : null;
    }
}

local bag = JsonBag({ host = "localhost" });
print(bag.host + ", " + bag.missing + "\n");
