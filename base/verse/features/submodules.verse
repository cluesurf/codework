math<public> := module:
    Square<public>(X : int) : int =
        X * X

    test<public> := module:
        RunChecks<public>() : logic =
            if (Square(5) = 25) then true else false

RunSubmoduleDemo() : tuple(int, logic) =
    (math.Square(5), math.test.RunChecks())
