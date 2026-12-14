mtype = { CIRCLE, RECTANGLE };
typedef Shape { mtype tag; int a; int b }

inline areaScaled(s, out) {
  if
  :: s.tag == CIRCLE -> out = (3141593 * s.a * s.a) / 10
  :: s.tag == RECTANGLE -> out = s.a * s.b * 100000
  fi
}

init {
  Shape c; Shape r; int ac; int ar;
  c.tag = CIRCLE; c.a = 2;
  r.tag = RECTANGLE; r.a = 3; r.b = 4;
  areaScaled(c, ac); areaScaled(r, ar);
  assert(ac == 1256637 && ar == 1200000)
}
