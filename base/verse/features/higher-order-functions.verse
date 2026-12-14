ApplyTwice(Fn : type{_(:int) : int}, Value : int) : int =
    Fn(Fn(Value))

AddThree(X : int) : int =
    X + 3

Double(X : int) : int =
    X * 2

RunHigherOrder() : tuple(int, int) =
    (ApplyTwice(AddThree, 4), ApplyTwice(Double, 3))
