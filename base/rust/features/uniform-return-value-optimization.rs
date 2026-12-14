use std::sync::atomic::{AtomicUsize, Ordering};

static COPY_COUNT: AtomicUsize = AtomicUsize::new(0);

struct TrackedBuffer {
    tag: &'static str,
}

impl Clone for TrackedBuffer {
    fn clone(&self) -> Self {
        COPY_COUNT.fetch_add(1, Ordering::Relaxed);
        Self { tag: self.tag }
    }
}

fn make_buffer(tag: &'static str) -> TrackedBuffer {
    TrackedBuffer { tag }
}

fn main() {
    let item = make_buffer("alpha");
    println!("{} copies={}", item.tag, COPY_COUNT.load(Ordering::Relaxed));
}
