classdef Printable
  methods
    function label = printLabel(obj)
      label = "label";
    endfunction
  endmethods
endclassdef

classdef Serializable
  methods
    function bytes = toBytes(obj)
      bytes = uint8([1, 2]);
    endfunction
  endmethods
endclassdef

classdef Document < Printable & Serializable
endclassdef

doc = Document();
printf("%s [%d %d]\n", doc.printLabel(), doc.toBytes());
