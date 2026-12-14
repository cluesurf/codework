classdef Vec2
  properties
    x
    y
  endproperties
  methods
    function obj = Vec2(x, y)
      obj.x = x;
      obj.y = y;
    endfunction
    function out = plus(a, b)
      out = Vec2(a.x + b.x, a.y + b.y);
    endfunction
  endmethods
endclassdef

sumVec = Vec2(1, 2) + Vec2(3, 4);
printf("Vec2(%d, %d)\n", sumVec.x, sumVec.y);
