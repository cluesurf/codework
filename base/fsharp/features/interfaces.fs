type IGreeter =
    abstract Greet: string -> string

type FriendlyGreeter() =
    interface IGreeter with
        member _.Greet(name) = $"Hello, {name}!"

let greetWith (greeter: IGreeter) name =
    greeter.Greet(name)

let greeter: IGreeter = FriendlyGreeter()
printfn "%s" (greetWith greeter "Ada")
