module ExactRationals

tuple[rat, rat] computeRationals() {
    rat total = 1r3 + 1r6;
    rat prod = 2r3 * 9r4;
    return <total, prod>;
}
