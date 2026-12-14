abstract class Shape() {
    shared formal Float area();
    shared String summary() => "area=``area()``";
}

class Rectangle(Float width, Float height) extends Shape() {
    shared actual Float area() => width * height;
}

shared void run() {
    print(Rectangle(4.0, 5.0).summary());
    // Shape(); // Compile-time error: cannot instantiate abstract class
}
