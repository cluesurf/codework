#version 3.7;
#declare Base = 10;
#macro AddBase(X)
  (X + Base)
#end
#macro Caller()
  #local Base = 100;
  AddBase(5)
#end
#debug concat(str(Caller(), 0, 0), "\n")
