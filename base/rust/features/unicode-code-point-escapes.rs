fn main() {
    let badge = "\u{03BB} \u{1F680}";
    let scalars: Vec<u32> = badge.chars().map(|c| c as u32).collect();
    println!("{badge} -> {:X?}", scalars);
}
