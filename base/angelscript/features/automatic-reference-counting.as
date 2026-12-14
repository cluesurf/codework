array<string> dropLog;

class TrackedBuffer {
    string label;
    TrackedBuffer(const string &in label) { this.label = label; }
    ~TrackedBuffer() { dropLog.insertLast(label); }
}

void main() {
    TrackedBuffer@ first = TrackedBuffer("alpha");
    TrackedBuffer@ second = @first;
    @first = null;  // refcount is 1; still alive
    @second = null; // refcount reaches 0; destructor runs immediately
    print(dropLog[0] + "\n");
}
