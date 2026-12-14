class Rectangle {
    width = 0;
    height = 0;
    area = 0;
    constructor(w, h) {
        if (w <= 0 || h <= 0) {
            throw "dimensions must be positive";
        }
        width = w;
        height = h;
        area = w * h;
    }
}

local rect = Rectangle(3, 6);
print(rect.area + "\n");
