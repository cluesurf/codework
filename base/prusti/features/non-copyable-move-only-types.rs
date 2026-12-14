struct FileHandle {
    fd: i32,
}

fn close(handle: FileHandle) -> i32 {
    handle.fd
}

fn main() {
    let handle1 = FileHandle { fd: 3 };
    let handle2 = handle1;
    assert_eq!(close(handle2), 3);
    // Calling `close(handle1)` fails compilation (E0382: use of moved value).
}
