fn record_ping() -> () {}

fn verify_unit() -> bool {
    let done: () = record_ping();
    done == ()
}

fn main() {
    assert_eq!(verify_unit(), true);
}
