use std::cell::Cell;
use std::thread;

thread_local! {
    static COUNTER: Cell<u32> = const { Cell::new(0) };
}

fn bump(times: u32) -> u32 {
    COUNTER.with(|c| {
        for _ in 0..times {
            c.set(c.get() + 1);
        }
        c.get()
    })
}

fn main() {
    let a = thread::spawn(|| bump(3)).join().unwrap();
    let b = thread::spawn(|| bump(7)).join().unwrap();
    let main_val = COUNTER.with(Cell::get);
    println!("A={a} B={b} main={main_val}");
}
