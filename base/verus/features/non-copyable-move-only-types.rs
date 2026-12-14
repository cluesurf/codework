use vstd::prelude::*;

verus! {

pub struct FileHandle {
    pub fd: i32,
}

pub fn close_handle(handle: FileHandle) -> (closed_fd: i32)
    ensures
        closed_fd == handle.fd,
{
    handle.fd
}

pub fn transfer_and_close() -> (closed_fd: i32)
    ensures
        closed_fd == 7,
{
    let handle1 = FileHandle { fd: 7 };
    let handle2 = handle1;
    // Passing `handle1` again fails compilation (E0382: use of moved value).
    close_handle(handle2)
}

} // verus!

fn main() {
    assert_eq!(transfer_and_close(), 7);
}
