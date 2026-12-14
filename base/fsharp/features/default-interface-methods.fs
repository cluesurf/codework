[<AbstractClass>]
type Greeter() =
    abstract Name: unit -> string
    abstract Welcome: unit -> string
    default this.Welcome() = $"Hello, {this.Name()}"

type PlainGreeter(name: string) =
    inherit Greeter()
    override _.Name() = name

type FormalGreeter(name: string) =
    inherit Greeter()
    override _.Name() = name
    override this.Welcome() = $"Greetings, Dr. {this.Name()}"

printfn "%s" (PlainGreeter("Mia").Welcome())
printfn "%s" (FormalGreeter("Mia").Welcome())
