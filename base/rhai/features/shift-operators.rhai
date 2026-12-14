let left = 3 << 2;
let arith_right = -16 >> 2;
let logical_right = (-16 & 0xFFFF_FFFF) >> 2;

print(left);          // 12
print(arith_right);   // -4
print(logical_right); // 1073741820
