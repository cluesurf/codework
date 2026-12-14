module Backtracking

list[str] colors = ["red", "green", "blue"];
set[str] allowed = {"blue"};

str findAllowed() {
    // Generator backtracks past "red" and "green" until "blue" succeeds
    for (str c <- colors, c in allowed) {
        return c;
    }
    return "none";
}
