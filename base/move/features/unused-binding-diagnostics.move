module demo::unused_binding_diagnostics {
    // Declaring `let extra = width + height;` without reading it emits a compiler warning.
    // Prefixing or discarding with `_` satisfies Move's unused-binding check cleanly.
    public fun compute_area(width: u64, height: u64): u64 {
        let _extra = width + height;
        width * height
    }

    #[test]
    fun test_compute_area() {
        assert!(compute_area(6, 7) == 42, 0);
    }
}
