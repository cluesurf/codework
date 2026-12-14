TwoStepFiber := Object clone do(
    coroutine ::= nil
    output ::= nil
    yieldStep := method(label, setOutput(label); coroutine parentCoroutine resume)
    run := method(yieldStep("step1"); yieldStep("step2"))

    resumeStep := method(
        if(coroutine isNil,
            setCoroutine(Coroutine clone)
            coroutine setRunTarget(self) setRunLocals(self) setRunMessage(message(run))
        )
        coroutine setParentCoroutine(Coroutine currentCoroutine)
        coroutine resume
        output
    )
)

runTwoStepFiber := method(
    fiber := TwoStepFiber clone
    list(fiber resumeStep, fiber resumeStep)
)

runTwoStepFiber println // list("step1", "step2")
