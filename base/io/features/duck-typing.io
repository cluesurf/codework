Dog := Object clone do(
    speak := method("woof")
)

Robot := Object clone do(
    speak := method("beep")
)

announce := method(speaker,
    speaker speak
)

announce(Dog clone) println   // woof
announce(Robot clone) println // beep
