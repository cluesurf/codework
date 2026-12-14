divert(`-1')dnl
define(`val_small', `eval(127 & 255)')dnl
define(`val_port', `eval(65535 & 65535)')dnl
define(`val_int32_max', `eval((1 << 30) - 1 + (1 << 30))')dnl
divert(`0')dnl
small=val_small (Int8, 1 byte)
port=val_port (UInt16, 2 bytes)
int32_max=val_int32_max (Int32, 4 bytes)
