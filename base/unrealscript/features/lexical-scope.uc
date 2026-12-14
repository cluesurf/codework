class ScopeDemo extends Object;

var int Base;

function int AddBase(int X) {
    return X + Base;
}

function int RunCaller() {
    local int Base;
    Base = 100;
    return AddBase(5);
}

defaultproperties {
    Base=10
}
