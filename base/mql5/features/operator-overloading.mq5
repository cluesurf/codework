struct Vec2 {
   int x;
   int y;
   Vec2(int px = 0, int py = 0) : x(px), y(py) {}
   Vec2 operator+(const Vec2 &other) const {
      return Vec2(x + other.x, y + other.y);
   }
};

void OnStart() {
   Vec2 sum = Vec2(1, 2) + Vec2(3, 4);
   Print("(", sum.x, ", ", sum.y, ")");
}
