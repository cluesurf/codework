class TrackedBuffer : Object {
    private string label;
    private GenericArray<string> log;

    public TrackedBuffer (string label, GenericArray<string> log) {
        this.label = label;
        this.log = log;
    }

    ~TrackedBuffer () {
        log.add (@"deinit:$label");
    }
}

void main () {
    var log = new GenericArray<string> ();
    TrackedBuffer? first = new TrackedBuffer ("alpha", log);
    TrackedBuffer? second = first;

    first = null;
    assert (log.length == 0);

    second = null;
    assert (log.length == 1 && log[0] == "deinit:alpha");
    print ("%s\n", log[0]);
}
