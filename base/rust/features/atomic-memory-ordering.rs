use std::sync::Arc;
use std::sync::atomic::{AtomicBool, AtomicI32, Ordering};
use std::thread;

fn main() {
    let payload = Arc::new(AtomicI32::new(0));
    let ready = Arc::new(AtomicBool::new(false));
    let (p, r) = (Arc::clone(&payload), Arc::clone(&ready));

    let producer = thread::spawn(move || {
        p.store(42, Ordering::Relaxed);
        r.store(true, Ordering::Release);
    });

    while !ready.load(Ordering::Acquire) {
        std::hint::spin_loop();
    }
    println!("{}", payload.load(Ordering::Relaxed));
    producer.join().unwrap();
}
