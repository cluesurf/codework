class PlayerNode extends Actor placeable;

var(Movement) float MoveSpeed <ClampMin=0.0 | ClampMax=20.0>;

function float ReadSpeed() {
    return MoveSpeed;
}

defaultproperties {
    MoveSpeed=5.0
}
