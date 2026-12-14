class LibCBridge extends Object DLLBind(msvcrt);

dllimport final function int abs(int Value);

function Run() {
    local int PositiveFromNeg, PositiveFromPos;
    PositiveFromNeg = abs(-42);
    PositiveFromPos = abs(17);
}
