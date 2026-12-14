trait Named {
    fn name(&self) -> &str;
}

// Supertrait bound requires `Self: Named` for every implementor of `Loggable`.
trait Loggable: Named {
    fn format_log(&self) -> String {
        format!("[{}] ready", self.name())
    }
}

struct Service(&'static str);

impl Named for Service {
    fn name(&self) -> &str {
        self.0
    }
}

impl Loggable for Service {}

// `impl Loggable for Orphan {}` without `impl Named for Orphan` is rejected (E0277).
#[kani::proof]
fn verify_self_types() {
    let service = Service("api");
    assert_eq!(service.format_log(), "[api] ready");
}
