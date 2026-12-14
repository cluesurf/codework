// Official F# Language Server (FsAutoComplete / Ionide LSP)
// Hover on greet reports: val greet: name: string -> string
let greet (name: string) : string =
    $"Hello, {name}!"

printfn "%s" (greet "Ada")
