incrementDemo(): (int, int, int) {
    counter := 5;
    before := counter++;     # returns 5, counter becomes 6
    after := (counter += 1); # increments counter to 7, returns 7
    return (before, after, counter);
}
