port module ForeignFunctionDeclarations exposing (callForeignAbs, onAbsResult, requestAbs)


-- Elm routes foreign host calls through typed ports rather than direct C FFI,
-- keeping the Elm runtime pure while JS or WebAssembly executes external code.
port requestAbs : Int -> Cmd msg


port onAbsResult : (Int -> msg) -> Sub msg


callForeignAbs : Cmd msg
callForeignAbs =
    Cmd.batch
        [ requestAbs (-42)
        , requestAbs 17
        ]
