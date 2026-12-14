#version 3.7;
#declare Total = 0;
#for (Idx, 1, 5, 1)
  #declare Total = Total + Idx * Idx;
#end
#debug concat(str(Total, 0, 0), "\n")
