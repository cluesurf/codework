fn safe_div(a: f64, b: f64) -> Result<f64, str> {
    if b == 0.0 {
        return Err("#DIV/0!");
    }
    return Ok(a / b);
}

fn formula(divisor: f64) -> Result<f64, str> {
    match safe_div(10.0, divisor) {
        Ok(quotient) => { return Ok(quotient + 5.0); }
        Unknown(msg) => { return Unknown(msg); }
        Err(code) => { return Err(code); }
    }
}
