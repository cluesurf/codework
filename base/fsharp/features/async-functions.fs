let resolveName name = async { return name }

let fetchGreeting name =
    async {
        let! resolved = resolveName name
        return $"Hello, {resolved}!"
    }

let message = fetchGreeting "Ada" |> Async.RunSynchronously
printfn "%s" message
