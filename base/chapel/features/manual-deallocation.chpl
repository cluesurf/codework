use CTypes;

var ptr: c_ptr(int) = allocate(int, 4);
ptr[0] = 5;
ptr[1] = 10;
ptr[2] = 15;
ptr[3] = 20;

var total = 0;
for i in 0..<4 {
  total += ptr[i];
}

deallocate(ptr);
ptr = nil;

assert(total == 50 && ptr == nil);
writeln(total);
