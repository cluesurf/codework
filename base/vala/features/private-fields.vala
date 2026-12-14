class SecretCounter : Object {
    private int count = 0;

    public int next () {
        count++;
        return count;
    }
}

void main () {
    var counter = new SecretCounter ();
    print ("%d %d\n", counter.next (), counter.next ());
    // int leaked = counter.count; // compile error: Access to private member denied
}
