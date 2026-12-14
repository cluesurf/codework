small = int8(127);
port = uint16(65535);
counter = int64(1000000000000);

// modulo(inttype(x), 10) yields the exact byte width: 1, 2, 4, or 8
bytes = [modulo(inttype(small), 10), modulo(inttype(port), 10), modulo(inttype(counter), 10)];
disp(bytes); // 1  2  8
