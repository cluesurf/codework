class TrackedBuffer {
    string label;
    fun @construct(string name) { name => label; }
    fun @destruct() { <<< "released:", label >>>; }
}

new TrackedBuffer("alpha") @=> TrackedBuffer first;
first @=> TrackedBuffer second;
null @=> first;  // reference count drops 2 -> 1 (still alive)
null @=> second; // reference count drops 1 -> 0 (runs @destruct immediately)
