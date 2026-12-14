classdef SecretCounter < handle
  properties (Access = private)
    count = 0
  endproperties
  methods
    function val = next(obj)
      obj.count += 1;
      val = obj.count;
    endfunction
  endmethods
endclassdef

counter = SecretCounter();
printf("%d %d\n", counter.next(), counter.next());
# Reading counter.count outside the class raises an access error
