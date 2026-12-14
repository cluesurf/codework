const count = 4
var buffer = cast[ptr UncheckedArray[int]](alloc(count * sizeof(int)))
buffer[0] = 5
buffer[1] = 10
buffer[2] = 15
buffer[3] = 20

var total = 0
for i in 0 ..< count:
  total += buffer[i]

dealloc(buffer)
buffer = nil
echo total
