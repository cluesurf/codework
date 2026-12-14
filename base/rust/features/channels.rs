use std::sync::mpsc;
use std::thread;

fn main() {
    let (tx, rx) = mpsc::channel::<i32>();
    thread::spawn(move || {
        tx.send(21).unwrap();
    });
    let doubled = rx.recv().unwrap() * 2;
    println!("{doubled}");
}
