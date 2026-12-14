use vstd::prelude::*;

verus! {

pub tracked struct OpenPermission {
    pub fd: int,
}

pub struct FileHandle {
    pub fd: i32,
    pub perm: Tracked<OpenPermission>,
}

pub fn open_handle(fd: i32) -> (handle: FileHandle)
    ensures
        handle.fd == fd,
        handle.perm@.fd == fd as int,
{
    let tracked perm = OpenPermission { fd: fd as int };
    FileHandle { fd, perm: Tracked(perm) }
}

pub fn close_handle(handle: FileHandle) -> (closed_fd: i32)
    requires
        handle.perm@.fd == handle.fd as int,
    ensures
        closed_fd == handle.fd,
{
    let FileHandle { fd, perm } = handle;
    let tracked _consumed = perm.get();
    fd
}

} // verus!

fn main() {
    let handle = open_handle(3);
    assert_eq!(close_handle(handle), 3);
    // Reusing `handle` after `close_handle` is rejected statically by ownership.
}
