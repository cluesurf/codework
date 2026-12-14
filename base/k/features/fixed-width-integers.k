/ K4 fixed-width integer literals specify exact storage widths in bytes.
small:0x7f              / 1-byte byte  (127)
shortMax:32767h         / 2-byte int16 (32767)
port:65535i             / 4-byte int32 (65535)
counter:1000000000000j  / 8-byte int64 (1000000000000)

widths:`byte`int16`int32`int64!1 2 4 8
(small;shortMax;port;counter;widths)
