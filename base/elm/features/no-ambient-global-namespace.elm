module NoAmbientGlobalNamespace exposing (Greeter, HostPlatform, fakePlatform, makeGreeter, sample)


type alias HostPlatform =
    { clock : () -> String, write : String -> String }


type alias Greeter =
    { hello : () -> String }


makeGreeter : HostPlatform -> Greeter
makeGreeter platform =
    { hello = \() -> platform.write ("hello at " ++ platform.clock ()) }


fakePlatform : HostPlatform
fakePlatform =
    { clock = \() -> "12:00", write = identity }


sample : String
sample =
    let
        greeter = makeGreeter fakePlatform
    in
    greeter.hello ()
