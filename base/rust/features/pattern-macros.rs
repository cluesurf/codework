macro_rules! unless {
    ($cond:expr, $body:expr) => {
        if !($cond) {
            $body;
        }
    };
}

fn main() {
    let mut total = 0;
    unless!(false, total = 99);
    unless!(true, total = 0);
    println!("{total}");
}
