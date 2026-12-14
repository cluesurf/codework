string? find_nick (int id) {
    if (id == 1) {
        return "ada";
    }
    return null;
}

int nick_length (int id) {
    string? nick = find_nick (id);
    if (nick == null) {
        return 0;
    }
    return nick.length;
}

void main () {
    print ("%d %d\n", nick_length (1), nick_length (9));
}
