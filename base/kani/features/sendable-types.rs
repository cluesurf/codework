use std::marker::PhantomData;
use std::thread;

struct JobPacket {
    identifier: u32,
}

struct UnsafeCursor {
    _not_send: PhantomData<*mut u8>,
}

fn main() {
    let packet = JobPacket { identifier: 7 };
    let _cursor = UnsafeCursor { _not_send: PhantomData };
    // Capturing `_cursor` in `thread::spawn` fails compilation because `*mut u8` is `!Send`.
    let result = thread::spawn(move || packet.identifier).join().unwrap();
    assert_eq!(result, 7);
}
