fn log_here() -> String {
    format!("{}:{}", file!(), line!())
}

fn main() {
    println!("{}", log_here());
}
