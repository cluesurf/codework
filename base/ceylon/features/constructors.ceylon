class Rectangle(shared Integer width, shared Integer height) {
    assert (width > 0 && height > 0);
    shared Integer area = width * height;
}

shared void run() {
    value box = Rectangle(3, 6);
    print("width=``box.width`` height=``box.height`` area=``box.area``");
    try {
        value invalid = Rectangle(-1, 4);
        print(invalid.area);
    } catch (AssertionError error) {
        print("invalid dimensions rejected");
    }
}
