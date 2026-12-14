use std::mem;

fn sum_heap_values() -> int {
    let mut pointer: *mut int = mem::alloc(4);
    pointer[0] = 5;
    pointer[1] = 10;
    pointer[2] = 15;
    pointer[3] = 20;
    let total = pointer[0] + pointer[1] + pointer[2] + pointer[3];
    mem::free(pointer);
    pointer = null;
    return total;
}
