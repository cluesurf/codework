function Rectangle(_width, _height) constructor {
    if (_width <= 0 || _height <= 0) {
        throw "Dimensions must be positive";
    }
    width = _width;
    height = _height;
    area = width * height;
}

var rect = new Rectangle(3, 6);
