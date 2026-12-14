void main () {
    bool is_ready = true;
    bool has_error = false;

    bool can_proceed = is_ready && !has_error;
    bool blocked = !is_ready || has_error;
    bool comparison = false || (3 > 5);
    // if (1) {} // compile error: int is not implicitly convertible to bool

    Value boxed = is_ready;
    assert (boxed.holds (typeof (bool)));
    print ("%s %s %s\n", can_proceed.to_string (), blocked.to_string (), comparison.to_string ());
}
