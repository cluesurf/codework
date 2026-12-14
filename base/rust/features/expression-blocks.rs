fn main() {
    let area = {
        let width = 6;
        let height = 7;
        width * height
    };
    // `width` is not in scope outside the block.
    println!("{area}");
}
