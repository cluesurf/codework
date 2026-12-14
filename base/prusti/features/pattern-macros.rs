macro_rules! unless {
    ($condition:expr, $action:stmt) => {
        if !($condition) {
            $action
        }
    };
}

fn main() {
    let mut total = 0;
    unless!(false, total = 99);
    assert_eq!(total, 99);
    unless!(true, total = 0);
    assert_eq!(total, 99);
}
