#version 3.7;
#macro Halvings(N)
  #local Cur = N;
  #local Steps = 0;
  #while (Cur > 1)
    #local Cur = floor(Cur / 2);
    #local Steps = Steps + 1;
  #end
  Steps
#end
#debug concat(str(Halvings(1), 0, 0), " ", str(Halvings(16), 0, 0), "\n")
