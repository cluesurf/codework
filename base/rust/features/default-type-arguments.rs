struct Container<T = String> {
    value: T,
}

fn main() {
    let default_box: Container = Container { value: String::from("ready") };
    let int_box: Container<i32> = Container { value: 42 };
    println!("{} {}", default_box.value, int_box.value);
}
