String? findNick(Integer id)
        => if (id == 1) then "ada" else null;

Integer nickLength(Integer id) {
    String? nick = findNick(id);
    if (exists nick) {
        return nick.size;
    }
    return 0;
}

shared void run() {
    print(nickLength(1));
    print(nickLength(9));
}
