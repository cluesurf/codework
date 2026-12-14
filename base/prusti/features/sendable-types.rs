use std::rc::Rc;
use std::thread;

struct JobPacket {
    id: i32,
}

struct UnsafeCursor {
    _shared: Rc<i32>,
}

fn main() {
    let packet = JobPacket { id: 7 };
    let result = thread::spawn(move || packet.id).join().unwrap();
    assert_eq!(result, 7);

    let _cursor = UnsafeCursor { _shared: Rc::new(1) };
    // Moving `_cursor` into `thread::spawn` fails compile-time `Send` checks (E0277).
}
