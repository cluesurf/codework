use std::mem::align_of;

#[repr(align(64))]
struct CacheLineCounter {
    count: u64,
}

fn main() {
    let counter = CacheLineCounter { count: 1 };
    let addr = (&counter as *const CacheLineCounter) as usize;
    println!("align={} mod64={}", align_of::<CacheLineCounter>(), addr % 64);
}
