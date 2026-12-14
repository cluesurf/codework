fn main(): i32 {
    const is_ready: bool = true;
    const has_error: bool = false;
    const can_proceed: bool = is_ready && !has_error;
    const blocked: bool = !is_ready || has_error;
    // const invalid: bool = 1; // compile error: integers are not booleans
    return if can_proceed && !blocked { 0 } else { 1 };
}
