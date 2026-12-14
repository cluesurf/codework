[indent=4]

exception DimensionError
    NON_POSITIVE

class Rectangle : Object
    prop readonly width : double
    prop readonly height : double
    prop readonly area : double

    construct (width : double, height : double) raises DimensionError
        if width <= 0.0 or height <= 0.0
            raise new DimensionError.NON_POSITIVE ("dimensions must be positive")
        _width = width
        _height = height
        _area = width * height

init
    try
        var valid = new Rectangle (3.0, 6.0)
        print ("area=%.1f", valid.area)
        var invalid = new Rectangle (-1.0, 4.0)
        print ("area=%.1f", invalid.area)
    except err : DimensionError
        print ("rejected: %s", err.message)
