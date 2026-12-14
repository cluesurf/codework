string display_name (string? nickname) {
    if (nickname == null) {
        return "guest";
    }
    return nickname;
}

void main () {
    string? nickname = null;
    print ("%s\n", display_name (nickname));
    print ("%s\n", display_name ("Ada"));
}
