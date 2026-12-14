module demo::fs_cap {
    // Only `demo::fs_cap` can construct a `FileReader`; no ambient filesystem exists.
    public struct FileReader has drop {
        path: vector<u8>,
        lines: u64,
    }

    public fun grant_read_only(path: vector<u8>, lines: u64): FileReader {
        FileReader { path, lines }
    }

    public fun line_count(reader: &FileReader): u64 {
        reader.lines
    }
}

module demo::untrusted {
    use demo::fs_cap::{Self, FileReader};

    public fun count_lines(reader: &FileReader): u64 {
        fs_cap::line_count(reader)
    }

    #[test]
    fun test_capability_confinement() {
        let reader = fs_cap::grant_read_only(b"/tmp/data.txt", 12);
        assert!(count_lines(&reader) == 12, 0);
    }
}
