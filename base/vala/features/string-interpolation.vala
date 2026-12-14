string format_status (string name, int unread_count) {
    return @"Hello, $name ($unread_count unread)";
}

void main () {
    print ("%s\n", format_status ("Ada", 3));
}
