// `nargo execute` starts execution at `fn main` and exits 0 on success.
fn main() {
    println("ready");
}

#[test]
fn test_designated_entry_point() {
    main();
}
