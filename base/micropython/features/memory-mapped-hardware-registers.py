import machine
import uctypes

UART_CONTROL_ADDR = 0x40001000
UART_CONTROL_LAYOUT = {
    "raw": 0 | uctypes.UINT32,
    "enable": 0 | uctypes.BFUINT32 | (0 << uctypes.BF_POS) | (1 << uctypes.BF_LEN),
    "baud_divider": 0 | uctypes.BFUINT32 | (1 << uctypes.BF_POS) | (7 << uctypes.BF_LEN),
}

uart_control = uctypes.struct(UART_CONTROL_ADDR, UART_CONTROL_LAYOUT, uctypes.NATIVE)
uart_control.raw = 0
uart_control.enable = 1
uart_control.baud_divider = 12

raw_word = machine.mem32[UART_CONTROL_ADDR]
print(hex(raw_word))
