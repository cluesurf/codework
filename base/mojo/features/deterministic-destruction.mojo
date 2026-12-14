from std.collections import List
from std.memory import UnsafePointer


struct ScopeGuard(Movable):
    var name: String
    var log: UnsafePointer[List[String]]

    fn __init__(out self, name: String, log: UnsafePointer[List[String]]):
        self.name = name
        self.log = log

    fn __del__(deinit self):
        self.log[].append("drop:" + self.name)


fn main():
    var log = List[String]()
    var log_ptr = UnsafePointer(to=log)
    if True:
        var outer = ScopeGuard("outer", log_ptr)
        if True:
            var inner = ScopeGuard("inner", log_ptr)
            _ = inner^
        _ = outer^
    print(log[0], log[1])
