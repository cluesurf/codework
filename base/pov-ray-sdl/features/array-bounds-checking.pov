#version 3.7;
#declare Nums = array[3] { 10, 20, 30 };
#macro ReadAt(Arr, Idx)
  #if (Idx < 0 | Idx >= dimension_size(Arr, 1))
    #error "Array index out of bounds"
  #end
  Arr[Idx]
#end
// Valid index returns 30; ReadAt(Nums, 5) halts parsing with bounds error
#debug concat(str(ReadAt(Nums, 2), 0, 0), "\n")
