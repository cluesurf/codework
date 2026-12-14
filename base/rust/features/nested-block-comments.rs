fn active_value() -> i32 {
    /* outer block comment
        /* inner nested block comment: let disabled = 99; */
        still commented out
    */
    42
}

fn main() {
    println!("{}", active_value());
}
