class FixedWidthDemo extends Object;

struct QWordInt {
    var int LowBits;
    var int HighBits;
};

function string ReportWidths() {
    local byte Small;
    local int Port;
    local QWordInt Counter;
    Small = 127;       // 1-byte unsigned 8-bit
    Port = 65535;      // 4-byte signed 32-bit
    Counter.LowBits = -727379968;
    Counter.HighBits = 232; // 8-byte 64-bit pair
    return "byte=1 int=4 qword=8";
}
