int string_length_or_minus_one (Value value) {
    if (value.holds (typeof (string))) {
        return value.get_string ().length;
    }
    return -1;
}

void main () {
    print ("%d\n", string_length_or_minus_one ("hello"));
    print ("%d\n", string_length_or_minus_one (42));
}
