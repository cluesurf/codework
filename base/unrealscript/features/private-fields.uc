class SecretCounter extends Object;

var private int Count;

function int Next() {
    Count++;
    return Count;
}

defaultproperties {
    Count=0
}
