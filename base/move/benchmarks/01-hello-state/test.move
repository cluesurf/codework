#[test_only]
module codework::hello_state_tests {
    use codework::hello_state;

    #[test]
    fun test_initial_greeting() {
        let state = hello_state::init();
        assert!(hello_state::greeting(&state) == b"Hello, world!", 0);
        assert!(hello_state::version(&state) == 1, 1);
    }

    #[test]
    fun test_deterministic_state() {
        let first = hello_state::init();
        let second = hello_state::init();
        assert!(hello_state::greeting(&first) == hello_state::greeting(&second), 2);
        assert!(hello_state::version(&first) == hello_state::version(&second), 3);
    }
}
