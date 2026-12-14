#import "Basic";

block_scope_demo :: () -> int, int {
    total := 10;
    inner_total := 0;
    {
        total := 25;
        inner_total = total;
    }
    return inner_total, total;
}

main :: () {
    inner_total, outer_total := block_scope_demo();
    print("(%, %)\n", inner_total, outer_total);
}
