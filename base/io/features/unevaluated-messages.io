Control := Object clone do(
    myIf := method(
        condition := call evalArgAt(0)
        branch := if(condition, call message argAt(1), call message argAt(2))
        call sender doMessage(branch)
    )
)

boom := method(
    Exception raise("unchosen branch must not execute")
)

Control myIf(true, "yes", boom()) println // yes
Control myIf(false, boom(), "no") println // no
