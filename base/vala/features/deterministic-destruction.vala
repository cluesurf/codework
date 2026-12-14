class ScopeGuard : Object {
    private string name;
    private GenericArray<string> log;

    public ScopeGuard (string name, GenericArray<string> log) {
        this.name = name;
        this.log = log;
    }

    ~ScopeGuard () {
        log.add (@"drop:$name");
    }
}

void main () {
    var log = new GenericArray<string> ();
    {
        var outer = new ScopeGuard ("outer", log);
        {
            var inner = new ScopeGuard ("inner", log);
            assert (inner != null);
        }
        assert (outer != null);
    }
    print ("%s, %s\n", log[0], log[1]);
}
