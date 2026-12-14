class BitwiseDemo extends Object;

function Run() {
    local int MaskA, MaskB;
    local int BitAnd, BitOr, BitXor, BitNot4;
    MaskA = 0xC; // 1100
    MaskB = 0xA; // 1010
    BitAnd = MaskA & MaskB;      // 8
    BitOr = MaskA | MaskB;       // 14
    BitXor = MaskA ^ MaskB;      // 6
    BitNot4 = (~MaskA) & 0xF;    // 3
}
