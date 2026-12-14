interface Greeter : Object {
    public abstract string name ();

    public virtual string welcome () {
        return @"Hello, $(name ())";
    }
}

class PlainGreeter : Object, Greeter {
    private string person;
    public PlainGreeter (string person) { this.person = person; }
    public string name () { return person; }
}

class FormalGreeter : Object, Greeter {
    private string person;
    public FormalGreeter (string person) { this.person = person; }
    public string name () { return person; }
    public string welcome () { return @"Greetings, Dr. $(name ())"; }
}

void main () {
    Greeter plain = new PlainGreeter ("Mia");
    Greeter formal = new FormalGreeter ("Mia");
    print ("%s\n%s\n", plain.welcome (), formal.welcome ());
}
