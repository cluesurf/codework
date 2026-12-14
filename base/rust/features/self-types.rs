trait Named {
    fn name(&self) -> &str;
}

trait Loggable: Named {
    fn format_log(&self) -> String {
        format!("[{}] ready", self.name())
    }
}

struct Service(&'static str);

impl Named for Service {
    fn name(&self) -> &str { self.0 }
}

impl Loggable for Service {}

// Implementing `Loggable` without `Named` is rejected at compile time (E0277).
fn main() {
    let service = Service("api");
    assert_eq!(service.format_log(), "[api] ready");
    println!("{}", service.format_log());
}
