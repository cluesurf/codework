component {
    variables.count = 0;

    public numeric function next() {
        variables.count++;
        return variables.count;
    }
}
// External access to instance.count fails because variables scope is private;
// calling instance.next() returns 1, then 2.
