#import "Basic";

Index_Selector :: #type () -> int;

call_counter := 0;

get_index :: () -> int {
    call_counter += 1;
    return 1;
}

bump_slot :: (counts: [] int, select_index: Index_Selector) {
    counts[select_index()] += 5;
}

main :: () {
    counts := int.[10, 20];
    bump_slot(counts, get_index);
    print("counts=% calls=%\n", counts, call_counter);
}
