T first_or_default<T> (GenericArray<T> items, T fallback) {
    if (items.length > 0) {
        return items[0];
    }
    return fallback;
}

void main () {
    var numbers = new GenericArray<int> ();
    numbers.add (10);
    numbers.add (20);

    var empty_words = new GenericArray<string> ();

    print ("%d\n", first_or_default<int> (numbers, 0));
    print ("%s\n", first_or_default<string> (empty_words, "none"));
}
