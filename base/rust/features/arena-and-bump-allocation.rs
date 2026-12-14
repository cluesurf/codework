struct BumpArena<const N: usize> {
    buf: [u8; N],
    offset: usize,
}

impl<const N: usize> BumpArena<N> {
    fn new() -> Self { Self { buf: [0; N], offset: 0 } }
    fn alloc_bytes(&mut self, size: usize) -> &mut [u8] {
        let start = self.offset;
        self.offset += size;
        &mut self.buf[start..self.offset]
    }
    fn reset(&mut self) { self.offset = 0; }
}

fn main() {
    let mut arena = BumpArena::<256>::new();
    for i in 1..=3 { arena.alloc_bytes(16)[0] = i; }
    let used = arena.offset;
    arena.reset();
    println!("used={used} after_reset={}", arena.offset);
}
