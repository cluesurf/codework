struct Inspector<'a> {
    label: &'a str,
}

impl Drop for Inspector<'_> {
    fn drop(&mut self) {
        println!("inspecting {}", self.label);
    }
}

fn main() {
    let message = String::from("active");
    let _inspector = Inspector { label: &message };
    // Declaring `_inspector` before `message` fails dropck because `message` would drop first.
}
