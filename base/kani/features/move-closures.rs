#[kani::proof]
fn verify_move_closures() {
    let greeting = String::from("hello");
    let greet = move || format!("{greeting} world");
    // Using `greeting` here fails compilation (E0382: borrow of moved value).

    assert_eq!(greet(), "hello world");
}
