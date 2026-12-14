function NatToString(n: nat): string
  decreases n
{
  var digits := "0123456789";
  if n < 10 then [digits[n]]
  else NatToString(n / 10) + [digits[n % 10]]
}

type NonNegReal = r: real | r >= 0.0 witness 0.0

trait Shape {
  function Area(): NonNegReal

  function Summary(): string {
    var whole := Area().Floor;
    "area=" + NatToString(whole) + ".0"
  }
}

class Rectangle extends Shape {
  const width: NonNegReal
  const height: NonNegReal

  constructor(w: NonNegReal, h: NonNegReal)
    requires w > 0.0 && h > 0.0
    ensures width == w && height == h
  {
    width := w;
    height := h;
  }

  function Area(): NonNegReal {
    width * height
  }
}

method Main() {
  var rect: Shape := new Rectangle(4.0, 5.0);
  // new Shape() is rejected because traits with abstract members cannot be instantiated.
  assert rect.Area() == 20.0;
  print rect.Summary(), "\n";
}
