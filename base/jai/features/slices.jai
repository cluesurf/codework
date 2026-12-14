#import "Basic";

sum_view :: (items: [] int) -> int {
    total := 0;
    for items total += it;
    return total;
}

main :: () {
    items := int.[10, 20, 30, 40, 50];
    middle := array_view(items, 1, 3);
    print("%\n", sum_view(middle));
}
