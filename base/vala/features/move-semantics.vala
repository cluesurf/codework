int consume (owned string text) {
    return text.length;
}

void main () {
    string owned_text = "hello";
    int length = consume ((owned) owned_text);
    // owned_text is transferred (nulled out) without copying the backing buffer.
    print ("%d\n", length);
}
