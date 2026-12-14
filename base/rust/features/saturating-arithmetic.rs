fn main() {
    let added = 250_u8.saturating_add(20);
    let subtracted = 5_u8.saturating_sub(12);
    println!("{added} {subtracted}");
}
