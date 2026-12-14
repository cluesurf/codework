void main () {
    int counter = 5;
    int before = counter++;
    int after = ++counter;

    assert (before == 5 && after == 7 && counter == 7);
    print ("before=%d after=%d counter=%d\n", before, after, counter);
}
