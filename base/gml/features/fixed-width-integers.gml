var buf = buffer_create(16, buffer_fixed, 1);
buffer_write(buf, buffer_s8, 127);
buffer_write(buf, buffer_u16, 65535);
buffer_write(buf, buffer_s64, int64(1000000000000));

var size_i8 = buffer_sizeof(buffer_s8);
var size_u16 = buffer_sizeof(buffer_u16);
var size_i64 = buffer_sizeof(buffer_s64);
buffer_delete(buf);
