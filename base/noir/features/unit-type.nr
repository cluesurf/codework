fn record_ping() -> () {}

fn verify_unit() -> bool {
    let done: () = record_ping();
    done == ()
}

#[test]
fn test_unit_type() {
    assert(verify_unit());
}
