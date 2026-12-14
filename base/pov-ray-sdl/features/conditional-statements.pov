#version 3.7;
#declare Log = "";
#macro RecordSign(N)
  #if (N > 0)
    #declare Log = concat(Log, "pos ");
  #elseif (N = 0)
    #declare Log = concat(Log, "zero ");
  #else
    #declare Log = concat(Log, "neg ");
  #end
#end
RecordSign(5)
RecordSign(0)
RecordSign(-3)
#debug concat(Log, "\n")
