#version 3.7;
#macro MaxValue(A, B)
  (((A) > (B)) ? (A) : (B))
#end
#declare First = MaxValue(10, 25);
#declare Second = MaxValue(3 + 4, 6);
#debug concat(str(First, 0, 0), " ", str(Second, 0, 0), "\n")
