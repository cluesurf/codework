// Interactive session: io
// Io> x := 21
// ==> 21
// Io> x * 2
// ==> 42

replInput := method(expressions,
    session := Lobby clone
    lastResult := nil
    expressions foreach(line,
        lastResult = session doString(line)
    )
    lastResult
)

replInput(list("x := 21", "x * 2")) println // 42
