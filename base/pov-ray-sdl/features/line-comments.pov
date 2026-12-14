#version 3.7;
// Double the input number using a POV-Ray macro
#macro DoubleValue(N)
  (2 * N) // multiply N by 2
#end
#debug concat(str(DoubleValue(21), 0, 0), "\n")
