#include <core.p4>

const bit<3> ALU_ADD = 3w0;
const bit<3> ALU_SUB = 3w1;
const bit<3> ALU_AND = 3w2;
const bit<3> ALU_OR  = 3w3;
const bit<3> ALU_XOR = 3w4;

header alu_packet_t {
    bit<3>  opcode;
    bit<5>  padding;
    bit<32> operand_a;
    bit<32> operand_b;
    bit<32> result;
    bit<1>  zero_flag;
    bit<7>  flags_padding;
}

control AluCombinational(inout alu_packet_t packet) {
    apply {
        bit<32> computed = 32w0;
        if (packet.opcode == ALU_ADD) {
            computed = packet.operand_a + packet.operand_b;
        } else if (packet.opcode == ALU_SUB) {
            computed = packet.operand_a - packet.operand_b;
        } else if (packet.opcode == ALU_AND) {
            computed = packet.operand_a & packet.operand_b;
        } else if (packet.opcode == ALU_OR) {
            computed = packet.operand_a | packet.operand_b;
        } else if (packet.opcode == ALU_XOR) {
            computed = packet.operand_a ^ packet.operand_b;
        }
        packet.result = computed;
        packet.zero_flag = (computed == 32w0) ? 1w1 : 1w0;
    }
}
