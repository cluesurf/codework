let logHere () =
    $"{__SOURCE_FILE__}:{__LINE__}"

printfn "%s" (logHere ())
