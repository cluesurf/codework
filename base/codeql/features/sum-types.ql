newtype TShape =
  TCircle(float radius) { radius = 2.0 } or
  TRectangle(float width, float height) { width = 3.0 and height = 4.0 }

float area(TShape shape) {
  exists(float r | shape = TCircle(r) and result = 3.14159265 * r * r)
  or
  exists(float w, float h | shape = TRectangle(w, h) and result = w * h)
}

from TShape s
select area(s)
