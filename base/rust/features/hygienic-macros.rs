macro_rules! swap {
    ($a:ident, $b:ident) => {{
        let temp = $a;
        $a = $b;
        $b = temp;
    }};
}

fn main() {
    let mut temp = 10;
    let mut other = 25;
    swap!(temp, other);
    println!("temp={temp} other={other}");
}
