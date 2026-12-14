// Without `Copy`, `Drop`, or `Destruct`, `FileHandle` is strictly linear.
struct FileHandle {
    id: u32,
}

fn open_handle(id: u32) -> FileHandle {
    FileHandle { id }
}

fn close_handle(handle: FileHandle) -> u32 {
    let FileHandle { id } = handle;
    id
}

fn main() {
    let handle = open_handle(7);
    // Omitting `close_handle` fails with "Variable not dropped"; calling twice fails with moved error.
    let closed_id = close_handle(handle);
    assert_eq!(closed_id, 7);
}
