classdef TrackedBuffer < handle
  properties
    label
  endproperties
  methods
    function obj = TrackedBuffer(label)
      obj.label = label;
    endfunction
    function delete(obj)
      global dropLog;
      dropLog{end + 1} = obj.label;
    endfunction
  endmethods
endclassdef

global dropLog;
dropLog = {};
first = TrackedBuffer("alpha");
second = first;
clear first;
clear second;
disp(dropLog);
