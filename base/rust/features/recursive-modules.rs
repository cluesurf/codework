mod even {
    pub fn is_even(number: u32) -> bool {
        if number == 0 { true } else { super::odd::is_odd(number - 1) }
    }
}

mod odd {
    pub fn is_odd(number: u32) -> bool {
        if number == 0 { false } else { super::even::is_even(number - 1) }
    }
}

fn main() {
    assert!(even::is_even(4));
    assert!(!odd::is_odd(4));
    assert!(odd::is_odd(7));
    println!("{} {} {}", even::is_even(4), odd::is_odd(4), odd::is_odd(7));
}
