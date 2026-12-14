interface Greeter : Object {
    public abstract string greet (string name);
}

class FriendlyGreeter : Object, Greeter {
    public string greet (string name) {
        return @"Hello, $name!";
    }
}

void main () {
    Greeter greeter = new FriendlyGreeter ();
    print ("%s\n", greeter.greet ("Ada"));
}
