class LogicDemo extends Object;

var int ProbeCount;

function bool SafeDivides(int Divisor, int Dividend) {
    return Divisor != 0 && (Dividend % Divisor == 0);
}

function bool ProbeSideEffect() {
    ProbeCount++;
    return true;
}

function Run() {
    local bool DivResult, OrResult;
    DivResult = SafeDivides(0, 10);
    OrResult = true || ProbeSideEffect();
}
