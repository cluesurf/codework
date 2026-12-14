MACHINE code

SETS
    LOC = {idle, wait, cs}

VARIABLES
    flag1,
    flag2,
    turn,
    loc1,
    loc2

INVARIANT
    flag1 : BOOL &
    flag2 : BOOL &
    turn : {1, 2} &
    loc1 : LOC &
    loc2 : LOC &
    (loc1 : {wait, cs} => flag1 = TRUE) &
    (loc2 : {wait, cs} => flag2 = TRUE) &
    not(loc1 = cs & loc2 = cs)

INITIALISATION
    flag1 := FALSE ||
    flag2 := FALSE ||
    turn := 1 ||
    loc1 := idle ||
    loc2 := idle

OPERATIONS
    request1 =
        SELECT loc1 = idle THEN
            flag1 := TRUE ||
            turn := 2 ||
            loc1 := wait
        END;

    enter1 =
        SELECT loc1 = wait & (flag2 = FALSE or turn = 1) THEN
            loc1 := cs
        END;

    exit1 =
        SELECT loc1 = cs THEN
            flag1 := FALSE ||
            loc1 := idle
        END;

    request2 =
        SELECT loc2 = idle THEN
            flag2 := TRUE ||
            turn := 1 ||
            loc2 := wait
        END;

    enter2 =
        SELECT loc2 = wait & (flag1 = FALSE or turn = 2) THEN
            loc2 := cs
        END;

    exit2 =
        SELECT loc2 = cs THEN
            flag2 := FALSE ||
            loc2 := idle
        END

END
