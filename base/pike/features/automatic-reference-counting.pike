array(string) events = ({});

class TrackedBuffer {
    string label;

    protected void create(string name) {
        label = name;
    }

    protected void destroy(int reason) {
        events += ({ "deinit:" + label });
    }
}

int main() {
    TrackedBuffer|zero first = TrackedBuffer("alpha");
    TrackedBuffer|zero second = first;
    first = 0;
    write("after first cleared: %O\n", events);
    second = 0;
    write("after second cleared: %O\n", events);
    return 0;
}
