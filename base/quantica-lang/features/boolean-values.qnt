fn main() {
    let is_ready: bool = true;
    let has_error: bool = false;
    let can_proceed: bool = is_ready && !has_error;
    let blocked: bool = !is_ready || has_error;
    let compared: bool = false || (3 > 5);
    // Strict typing rejects integers where bool is required:
    // let invalid: bool = 1 && true;
    print((can_proceed, blocked, compared));
}
