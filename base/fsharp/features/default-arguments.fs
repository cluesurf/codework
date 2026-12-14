type Greeter =
    static member Greet(name: string, ?punctuation: string) =
        let mark = defaultArg punctuation "!"
        $"Hello, {name}{mark}"

printfn "%s" (Greeter.Greet("Ada"))
printfn "%s" (Greeter.Greet("Ada", "?"))
