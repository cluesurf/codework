type Animal() =
    abstract Sound: unit -> string
    default _.Sound() = "..."

type Dog() =
    inherit Animal()
    override _.Sound() = "woof"

type Cat() =
    inherit Animal()
    override _.Sound() = "meow"

let animals: Animal list = [ Dog(); Cat() ]
let sounds = animals |> List.map (fun animal -> animal.Sound())
printfn "%A" sounds
