use std::marker::PhantomData;
use std::thread;

struct JobPacket { id: u32 }
struct UnsafeCursor { _nosend: PhantomData<*mut u8> }

fn main() {
    let packet = JobPacket { id: 7 };
    let _cursor = UnsafeCursor { _nosend: PhantomData };
    // Moving `_cursor` into `thread::spawn` is rejected because `*mut u8` is `!Send`.
    let id = thread::spawn(move || packet.id).join().unwrap();
    println!("{id}");
}
