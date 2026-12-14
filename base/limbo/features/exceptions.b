parsePositive(text: string): int {
    n := int text;
    if (n <= 0) {
        raise "non-positive";
    }
    return n;
}

safeParse(text: string): int {
    {
        return parsePositive(text);
    } exception {
    "non-positive" =>
        return 0;
    }
}
