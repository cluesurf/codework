local nickname = null;

function display_name(value) {
    return value == null ? "guest" : value;
}

print(display_name(nickname) + ", " + display_name("") + ", " + display_name("Ada") + "\n");
