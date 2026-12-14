Shape: adt {
    pick {
    Circle =>
        radius: real;
    Rect =>
        width, height: real;
    }
};

area(shape: ref Shape): real {
    pick s := shape {
    Circle => return 3.141592653589793 * s.radius * s.radius;
    Rect   => return s.width * s.height;
    }
}
