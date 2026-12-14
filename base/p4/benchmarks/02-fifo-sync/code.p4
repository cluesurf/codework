#include <core.p4>
#include <v1model.p4>

const bit<32> FIFO_CAPACITY = 32w16;
const bit<32> FIFO_MASK = 32w15;

header fifo_command_t {
    bit<1>  push_enable;
    bit<1>  pop_enable;
    bit<1>  full_flag;
    bit<1>  empty_flag;
    bit<4>  padding;
    bit<32> write_data;
    bit<32> read_data;
    bit<32> occupancy;
}

control FifoSync(inout fifo_command_t command) {
    register<bit<32>>(16) slots;
    register<bit<32>>(1) head_pointer;
    register<bit<32>>(1) tail_pointer;
    register<bit<32>>(1) item_count;

    apply {
        bit<32> head;
        bit<32> tail;
        bit<32> count;
        head_pointer.read(head, 32w0);
        tail_pointer.read(tail, 32w0);
        item_count.read(count, 32w0);

        if (command.push_enable == 1w1 && count < FIFO_CAPACITY) {
            slots.write(tail, command.write_data);
            tail = (tail + 32w1) & FIFO_MASK;
            count = count + 32w1;
        }

        if (command.pop_enable == 1w1 && count > 32w0) {
            bit<32> value;
            slots.read(value, head);
            command.read_data = value;
            head = (head + 32w1) & FIFO_MASK;
            count = count - 32w1;
        }

        head_pointer.write(32w0, head);
        tail_pointer.write(32w0, tail);
        item_count.write(32w0, count);

        command.occupancy = count;
        command.full_flag = (count == FIFO_CAPACITY) ? 1w1 : 1w0;
        command.empty_flag = (count == 32w0) ? 1w1 : 1w0;
    }
}
