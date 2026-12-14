function sum_buffer(buf, count) {
    var total = 0;
    buffer_seek(buf, buffer_seek_start, 0);
    for (var i = 0; i < count; i++) {
        total += buffer_read(buf, buffer_s32);
    }
    return total;
}

var owned = buffer_create(12, buffer_fixed, 4);
buffer_write(owned, buffer_s32, 10);
buffer_write(owned, buffer_s32, 20);
var sum = sum_buffer(owned, 2);
buffer_write(owned, buffer_s32, 30);
buffer_delete(owned);
