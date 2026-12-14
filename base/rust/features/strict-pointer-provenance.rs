fn main() {
    let value: i64 = 42;
    let ptr: *const i64 = &value;
    let tagged_addr = ptr.addr() | 1;
    let untagged_addr = tagged_addr & !1;
    let rebuilt = ptr.with_addr(untagged_addr);
    let read_back = unsafe { *rebuilt };
    println!("{read_back}");
}
