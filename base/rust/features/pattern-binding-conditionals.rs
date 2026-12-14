fn format_port(port: Option<u16>) -> String {
    if let Some(p) = port {
        format!(":{p}")
    } else {
        String::from("default")
    }
}

fn main() {
    println!("{} {}", format_port(Some(8080)), format_port(None));
}
