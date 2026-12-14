#[derive(Debug)]
struct Profile {
    name: &'static str,
    role: &'static str,
    active: bool,
}

fn main() {
    let original = Profile { name: "Ada", role: "member", active: true };
    let promoted = Profile { role: "admin", ..original };
    println!("{promoted:?} original={}", original.role);
}
