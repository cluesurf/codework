// ChucK integers are fixed-width 64-bit signed values with explicit bit masking
127 & 0xff => int small;            // 8-bit signed range
65535 & 0xffff => int port;         // 16-bit unsigned range
1000000000000 => int counter;       // 64-bit signed integer

<<< small, port, counter >>>;
