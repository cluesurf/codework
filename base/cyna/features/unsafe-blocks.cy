fn read_unchecked(items: &[3]i32, index: usize): i32 {
    const base: *i32 = &items[0] as *i32;
    // return *(base + index); // compile error: raw pointer deref requires unchecked
    unchecked {
        return *(base + index);
    }
}

fn main(): i32 {
    const values: [3]i32 = [10, 20, 30];
    return if read_unchecked(&values, 1) == 20 { 0 } else { 1 };
}
