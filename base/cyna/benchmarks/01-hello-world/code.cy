extern {
    c("puts") fn puts(text: c_str): c_int;
}

export c("greet") fn greet(name: c_str): c_int {
    return puts(name);
}
