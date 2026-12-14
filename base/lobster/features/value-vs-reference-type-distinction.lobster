// struct copies by value while class aliases by reference
struct PointStruct:
    x: int

class PointClass:
    x: int

let orig_struct = PointStruct { 1 }
var copy_struct = orig_struct
copy_struct = PointStruct { 99 }

let orig_class = PointClass { 1 }
let copy_class = orig_class
copy_class.x = 99

assert orig_struct.x == 1 and orig_class.x == 99
print([orig_struct.x, orig_class.x])
