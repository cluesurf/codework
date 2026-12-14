#version 3.7;
#declare Clamp = function(Val, Low, High) {
  select(Val - Low, Low, select(High - Val, High, Val))
};

sphere {
  <0, 0, 0>, Clamp(1.5, 0.2, 1.0)
  pigment { color rgb <0.2, 0.6, 0.9> }
}
