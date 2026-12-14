module UnitType exposing (recordPing, verifyUnit)


recordPing : () -> ()
recordPing () =
    ()


verifyUnit : Bool
verifyUnit =
    let
        done : ()
        done =
            recordPing ()
    in
    done == ()
