fn record_ping() -> () {}

fn verify_unit() -> bool {
    let done: () = record_ping();
    done == ()
}

#[kani::proof]
fn check_unit_type() {
    assert!(verify_unit());
    assert_eq!(std::mem::size_of::<()>(), 0);
}
