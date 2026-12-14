#import "Basic";

sum_slice :: (items: [] int) -> int {
    total := 0;
    for items total += it;
    return total;
}

main :: () {
    data := int.[10, 20, 30, 40, 50];
    middle := array_view(data, 1, 3);
    same_address := *middle[0] == *data[1];
    print("sum=% same_address=%\n", sum_slice(middle), same_address);
}
