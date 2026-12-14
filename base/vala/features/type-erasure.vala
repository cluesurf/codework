class Box<T> : Object {
    public T value;

    public Box (T value) {
        this.value = value;
    }
}

bool same_runtime_box () {
    var int_box = new Box<int> (1);
    var string_box = new Box<string> ("a");
    return int_box.get_type () == string_box.get_type ();
}

void main () {
    print ("%s\n", same_runtime_box ().to_string ());
}
