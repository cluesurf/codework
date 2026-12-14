#version 3.7;
#declare Values = array[4] { 10, 20, 30, 0 };
#macro SumSlice(Arr, Count)
  #local Total = 0;
  #for (Idx, 0, Count - 1)
    #local Total = Total + Arr[Idx];
  #end
  Total
#end
#declare InitialSum = SumSlice(Values, 3);
#declare Values[3] = 40;
#debug concat(str(InitialSum, 0, 0), " -> ", str(Values[3], 0, 0), "\n")
