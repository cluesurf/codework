point_2d := tuple(float, float)

Manhattan(P : point_2d) : float =
    Abs(P(0)) + Abs(P(1))

RunTypeAlias() : float =
    RawPair : tuple(float, float) = (3.0, 4.0)
    Manhattan(RawPair)
