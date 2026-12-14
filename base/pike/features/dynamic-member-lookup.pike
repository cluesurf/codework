class JsonBag {
    private mapping(string:string) entries;

    protected void create(mapping(string:string) initial) {
        entries = initial;
    }

    protected string|zero `->(string key) {
        if (has_index(entries, key)) {
            return entries[key];
        }
        return UNDEFINED;
    }
}

int main() {
    JsonBag bag = JsonBag(([ "host": "localhost" ]));
    write("host=%O missing=%O\n", bag->host, bag->missing);
    return 0;
}
