#import "Basic";

main :: () {
    numbers := int.[1, 2, 3];
    total := 0;
    for value: numbers {
        doubled := value * 2;
        total += doubled;
    }
    print("%\n", total);
}
