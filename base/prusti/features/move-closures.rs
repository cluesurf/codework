fn main() {
    let greeting = String::from("hello");
    let greet = move || format!("{greeting} world");
    assert_eq!(greet(), "hello world");
    // Reading `greeting` here fails compilation (E0382: borrow of moved value).
}
