fn evaluate_flags() -> (bool, bool) {
    let is_ready: bool = true;
    let has_error: bool = false;
    // if 1 { return (true, false); } // compile error: expected bool, found int
    let can_proceed = is_ready && !has_error;
    let failed = !is_ready || has_error;
    return (can_proceed, failed);
}
