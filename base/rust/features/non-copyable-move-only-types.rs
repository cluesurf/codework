struct FileHandle {
    fd: i32,
}

fn close_handle(handle: FileHandle) -> i32 {
    handle.fd
}

fn main() {
    let handle1 = FileHandle { fd: 3 };
    let handle2 = handle1;
    // Calling `close_handle(handle1)` fails at compile time: value moved to `handle2`.
    println!("closed fd={}", close_handle(handle2));
}
