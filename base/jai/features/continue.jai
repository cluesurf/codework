#import "Basic";

sum_positive :: (items: [] int) -> int {
    total := 0;
    for items {
        if it < 0 continue;
        total += it;
    }
    return total;
}

main :: () {
    print("% %\n", sum_positive(int.[3, -1, 4, -2, 5]), sum_positive(int.[-5, -1]));
}
