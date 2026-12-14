Base : int = 10

AddBase(X : int) : int =
    X + Base

CallWithLocalShadow() : int =
    # Local Base shadows module Base only inside this function.
    Base : int = 100
    AddBase(5)
