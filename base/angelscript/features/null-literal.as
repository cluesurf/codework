class Nickname {
    string value;
    Nickname(const string &in value) { this.value = value; }
}

string displayName(const Nickname@ nickname) {
    if (nickname is null) {
        return "guest";
    }
    return nickname.value;
}

void main() {
    Nickname@ nickname = null;
    print(displayName(nickname) + "\n");
    @nickname = Nickname("ada");
    print(displayName(nickname) + "\n");
}
