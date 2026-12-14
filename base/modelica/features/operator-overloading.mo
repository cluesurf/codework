operator record Vec2
  Real x;
  Real y;

  encapsulated operator '+'
    function add
      input Vec2 a;
      input Vec2 b;
      output Vec2 result = Vec2(a.x + b.x, a.y + b.y);
    end add;
  end '+';
end Vec2;

model Vec2Demo
  Vec2 sumVec = Vec2(1.0, 2.0) + Vec2(3.0, 4.0); // Vec2(4.0, 6.0)
end Vec2Demo;
