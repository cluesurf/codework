fn mutate_via_raw_pointer(): i32 {
    var count: i32 = 10;
    const ptr: *mut i32 = &mut count as *mut i32;
    unchecked {
        *ptr = 25;
    }
    return count;
}

fn main(): i32 {
    return if mutate_via_raw_pointer() == 25 { 0 } else { 1 };
}
