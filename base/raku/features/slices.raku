sub sum-middle(@items --> Int) {
    @items[1..^4].sum
}

my @items = 10, 20, 30, 40, 50;
say sum-middle(@items);
