module demo::non_copyable_move_only_types {
    public struct FileHandle {
        fd: u64,
    }

    public fun close(handle: FileHandle): u64 {
        let FileHandle { fd } = handle;
        fd
    }

    #[test]
    fun test_move_only_handle() {
        let handle1 = FileHandle { fd: 3 };
        let handle2 = move handle1;
        // Calling `close(handle1)` after `move` fails with a compile-time use-after-move error.
        assert!(close(handle2) == 3, 0);
    }
}
