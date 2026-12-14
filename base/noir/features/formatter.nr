// Format canonically with the official formatter: nargo fmt
fn greet(name: str<3>) -> fmtstr<14, (str<3>,)> {
    f"Hello, {name}!"
}

fn main() {
    println(greet("Ada"));
}
