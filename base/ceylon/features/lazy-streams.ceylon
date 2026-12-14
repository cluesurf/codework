[Integer*] firstEvenNaturals(Integer count) {
    {Integer+} naturals = loop(1)((Integer n) => n + 1);
    return naturals
        .filter((Integer n) => n % 2 == 0)
        .take(count)
        .sequence();
}

shared void run() {
    print(firstEvenNaturals(4));
}
