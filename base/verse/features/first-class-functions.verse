AddOne(X : int) : int =
    X + 1

Square(X : int) : int =
    X * X

ApplyAll(Operations : []type{_(:int) : int}, Initial : int) : int =
    var Current : int = Initial
    for (Operation : Operations):
        set Current = Operation(Current)
    Current

RunFirstClass() : int =
    ApplyAll(array{AddOne, Square}, 3)
