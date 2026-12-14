Stepper := Object clone do(
    coroutine ::= nil
    yielded ::= nil
    yieldValue := method(value, setYielded(value); coroutine parentCoroutine resume)
    emitHelper := method(yieldValue("step-1"); yieldValue("step-2"))
    run := method(emitHelper; setYielded("done"))

    resumeNext := method(
        if(coroutine isNil,
            setCoroutine(Coroutine clone)
            coroutine setRunTarget(self) setRunLocals(self) setRunMessage(message(run))
        )
        coroutine setParentCoroutine(Coroutine currentCoroutine)
        coroutine resume
        yielded
    )
)

stepper := Stepper clone
stepper resumeNext println // step-1
stepper resumeNext println // step-2
stepper resumeNext println // done
