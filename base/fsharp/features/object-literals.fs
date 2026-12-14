type IUser =
    abstract Name: string
    abstract Role: string
    abstract Greet: unit -> string

let user =
    { new IUser with
        member _.Name = "Ada"
        member _.Role = "admin"
        member this.Greet() = $"Hello, {this.Name}" }

printfn "%s" (user.Greet())
printfn "%s" user.Role
