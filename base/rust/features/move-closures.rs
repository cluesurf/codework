fn main() {
    let greeting = String::from("hello");
    let greet = move || format!("{greeting} world");
    // Using `greeting` here fails to compile: value moved into closure.
    println!("{}", greet());
}
