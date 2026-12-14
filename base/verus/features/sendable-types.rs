use std::thread;
use vstd::prelude::*;

verus! {

#[derive(Clone, Copy)]
pub struct JobPacket {
    pub id: i32,
}

pub fn packet_id(packet: JobPacket) -> (id: i32)
    ensures
        id == packet.id,
{
    packet.id
}

} // verus!

// Holding a raw pointer makes `UnsafeCursor` non-`Send` automatically.
pub struct UnsafeCursor {
    pub ptr: *mut i32,
}

fn main() {
    let packet = JobPacket { id: 7 };
    let handle = thread::spawn(move || packet_id(packet));
    assert_eq!(handle.join().unwrap(), 7);
    // Moving `UnsafeCursor` into `thread::spawn` fails compilation (E0277: not `Send`).
    let mut value = 0;
    let _cursor = UnsafeCursor { ptr: &mut value };
}
