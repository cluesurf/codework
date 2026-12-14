mtype = { Circle, Rectangle };

typedef Shape {
  mtype tag;
  int radius;
  int width;
  int height;
};

inline areaMicros(s, out) {
  if
  :: s.tag == Circle -> out = 314159 * s.radius * s.radius
  :: s.tag == Rectangle -> out = s.width * s.height * 100000
  fi;
}

init {
  Shape c; Shape r; int a1, a2;
  c.tag = Circle; c.radius = 2;
  r.tag = Rectangle; r.width = 3; r.height = 4;
  areaMicros(c, a1); areaMicros(r, a2);
  assert(a1 == 1256636 && a2 == 1200000);
}
