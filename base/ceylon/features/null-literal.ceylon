String displayName(String? nickname) => nickname else "guest";

shared void run() {
    String? nickname = null;
    print(displayName(nickname));
    print(displayName("Ada"));
    print(displayName(""));
}
