fun string trim(string s) {
    return s.trim();
}

fun string titleCase(string s) {
    StringTokenizer tok;
    tok.set(s);
    "" => string out;
    while (tok.more()) {
        tok.next() => string w;
        if (out.length() > 0) " " +=> out;
        w.substring(0, 1).upper() + w.substring(1).lower() +=> out;
    }
    return out;
}

" ada lovelace " => trim => titleCase => string result;
<<< result >>>;
