Shape: adt {
    pick {
    Circle =>
        radius: real;
    Rectangle =>
        width, height: real;
    }
};

area(shape: ref Shape): real {
    pick s := shape {
    Circle =>
        return 3.141592653589793 * s.radius * s.radius;
    Rectangle =>
        return s.width * s.height;
    }
}
