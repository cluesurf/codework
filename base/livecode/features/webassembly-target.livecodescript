-- Exported handler for LiveCode WebAssembly (HTML5) deployment
function add pLeft, pRight
   return pLeft + pRight
end add

on openStack
   -- Callable from JavaScript host as add(20, 22) -> 42
   put add(20, 22) into field "Output"
end openStack
