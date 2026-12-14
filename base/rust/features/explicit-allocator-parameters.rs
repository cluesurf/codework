struct FixedBuffer<const N: usize> { buf: [u8; N], used: usize }

impl<const N: usize> FixedBuffer<N> {
    fn new() -> Self { Self { buf: [0; N], used: 0 } }
    fn alloc_slice(&mut self, len: usize) -> Result<&mut [u8], &'static str> {
        if self.used + len > N { return Err("OutOfMemory"); }
        let start = self.used;
        self.used += len;
        Ok(&mut self.buf[start..self.used])
    }
}

fn join_with_dash<'a, const N: usize>(alloc: &'a mut FixedBuffer<N>, left: &str, right: &str) -> Result<&'a str, &'static str> {
    let slot = alloc.alloc_slice(left.len() + 1 + right.len())?;
    slot[..left.len()].copy_from_slice(left.as_bytes());
    slot[left.len()] = b'-';
    slot[left.len() + 1..].copy_from_slice(right.as_bytes());
    Ok(std::str::from_utf8(slot).unwrap())
}

fn main() {
    let (mut ok_buf, mut tiny_buf) = (FixedBuffer::<64>::new(), FixedBuffer::<2>::new());
    println!("{:?} {:?}", join_with_dash(&mut ok_buf, "foo", "bar"), join_with_dash(&mut tiny_buf, "foo", "bar"));
}
