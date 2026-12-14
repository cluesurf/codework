string describe_any(mixed value) {
    if (intp(value)) {
        return (string)value;
    }
    if (stringp(value)) {
        return value;
    }
    if (value == Val.true) {
        return "true";
    }
    if (value == Val.false) {
        return "false";
    }
    return sprintf("%O", value);
}

int main() {
    write("%s %s %s\n",
          describe_any(42),
          describe_any("ok"),
          describe_any(Val.true));
    return 0;
}
