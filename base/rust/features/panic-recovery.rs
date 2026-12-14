use std::panic::catch_unwind;

fn safe_call(trigger_panic: bool) -> String {
    let outcome = catch_unwind(|| {
        if trigger_panic {
            panic!("boom");
        }
        "ok"
    });
    match outcome {
        Ok(status) => status.to_string(),
        Err(payload) => {
            let message = payload
                .downcast_ref::<&str>()
                .copied()
                .or_else(|| payload.downcast_ref::<String>().map(String::as_str))
                .unwrap_or("unknown panic");
            format!("recovered: {message}")
        }
    }
}

fn main() {
    assert_eq!(safe_call(false), "ok");
    assert_eq!(safe_call(true), "recovered: boom");
    println!("{} | {}", safe_call(false), safe_call(true));
}
