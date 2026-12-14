// Every scalar type in Power Fx accepts Blank() to represent an absent value
findNick(id: Number): Text =
    If(id = 1, "ada", Blank());

nickLength(id: Number): Number =
    With(
        { nick: findNick(id) },
        If(IsBlank(nick), 0, Len(nick))
    );

foundLength = nickLength(1);   // 3
missingLength = nickLength(9); // 0
