#[derive(Drop)]
struct FileHandle {
    fd: u32,
}

fn close(handle: FileHandle) -> u32 {
    handle.fd
}

fn main() {
    let handle_one = FileHandle { fd: 3 };
    let handle_two = handle_one;

    assert_eq!(close(handle_two), 3);
    // `close(handle_one);` fails compilation: `FileHandle` does not implement `Copy`.
}
