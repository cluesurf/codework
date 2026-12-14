// `double` rejects NaN/Infinity; `unrestricted double` permits IEEE-754 specials
[Exposed=(Window, Worker)]
interface CircleMath {
  double circleArea(double radius);
  unrestricted double divideSpecial(unrestricted double a, unrestricted double b);
};
