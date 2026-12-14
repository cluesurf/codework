nickname = null

func display_name(name) {
    if name == null {
        return "guest"
    }
    return name
}

print(display_name(nickname))
print(display_name(""))
print(display_name("Ada"))
