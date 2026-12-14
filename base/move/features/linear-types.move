module demo::linear_types {
    // Omitting both `copy` and `drop` makes `FileHandle` strictly linear (must be consumed once).
    public struct FileHandle {
        fd: u64,
    }

    public fun open(fd: u64): FileHandle {
        FileHandle { fd }
    }

    public fun close_handle(handle: FileHandle): u64 {
        let FileHandle { fd } = handle;
        fd
    }

    public fun with_handle(fd: u64): u64 {
        let handle = open(fd);
        // Returning without calling `close_handle` or calling it twice fails compilation.
        close_handle(handle)
    }

    #[test]
    fun test_linear_types() {
        assert!(with_handle(7) == 7, 0);
    }
}
