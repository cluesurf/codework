int total_chars (string[] words) {
    int total = 0;
    foreach (unowned string word in words) {
        total += word.char_count ();
    }
    return total;
}

void main () {
    string[] words = { "ant", "bear", "cat" };
    print ("%d\n", total_chars (words));
    print ("%d\n", total_chars (new string[0]));
}
