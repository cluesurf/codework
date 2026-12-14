#import "Basic";

first_or_default :: (items: [] $T, fallback: T) -> T {
    if items.count == 0 return fallback;
    return items[0];
}

main :: () {
    empty: [] string;
    print("% %\n", first_or_default(int.[10, 20], 0), first_or_default(empty, "none"));
}
