#import "Basic";

add_asm :: (a: u64, b: u64) -> u64 {
    result: u64 = 0;
    #asm {
        lhs: gpr;
        rhs: gpr;
        mov.q lhs, a;
        mov.q rhs, b;
        add.q lhs, rhs;
        mov.q result, lhs;
    }
    return result;
}

main :: () {
    print("%\n", add_asm(19, 23));
}
