sub hypotenuse(Numeric $width, Numeric $height --> Num) {
    my sub square(Numeric $value) {
        $value * $value
    }
    sqrt(square($width) + square($height))
}

say hypotenuse(3.0, 4.0);
say hypotenuse(5.0, 12.0);
