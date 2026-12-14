/* Pack 4-bit version (6), 4-bit flags (3), and 8-bit length (42) */
DECLARE (VERSION, FLAGS, LEN, HEADER, BYTE0, BYTE1) FIXED;
VERSION = 6;
FLAGS = 3;
LEN = 42;
HEADER = SHL(SHL(VERSION, 4) | FLAGS, 8) | LEN;
BYTE0 = SHR(HEADER, 8);
BYTE1 = HEADER & "(4)FF";
OUTPUT = 'BYTE0=' || BYTE0 || ' BYTE1=' || BYTE1;
EOF
