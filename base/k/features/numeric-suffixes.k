/ K4 numeric suffixes fix exact bit width and type directly at the literal site.
small:0xff     / 1-byte unsigned byte (255)
wide:1000j     / 8-byte signed 64-bit integer
ratio:0.5e     / 4-byte IEEE-754 float32
half:255h      / 2-byte signed 16-bit integer
flag:1b        / 1-byte boolean

byteSizes:(`x`h`e`j`b)!1 2 4 8 1
(small;wide;ratio;byteSizes`x`j`e)
