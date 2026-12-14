def hypotenuse($width; $height):
  def square($value): $value * $value;
  (square($width) + square($height)) | sqrt;

hypotenuse(3; 4)
