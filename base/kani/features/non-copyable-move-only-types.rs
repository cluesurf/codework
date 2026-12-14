struct FileHandle {
    descriptor: i32,
}

fn close(handle: FileHandle) -> i32 {
    handle.descriptor
}

#[kani::proof]
fn verify_move_only_types() {
    let handle_one = FileHandle { descriptor: 3 };
    let handle_two = handle_one;
    // `close(handle_one)` fails compilation (E0382: value used after move).
    assert_eq!(close(handle_two), 3);
}
