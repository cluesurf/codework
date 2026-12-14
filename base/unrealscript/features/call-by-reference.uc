class SwapDemo extends Object;

function SwapValues(out int Left, out int Right) {
    local int Saved;
    Saved = Left;
    Left = Right;
    Right = Saved;
}

function Run() {
    local int Alpha, Beta;
    Alpha = 10;
    Beta = 25;
    SwapValues(Alpha, Beta);
}
