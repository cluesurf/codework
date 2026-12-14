let endsSum values =
    match values with
    | [] -> 0
    | [ only ] -> only
    | first :: rest -> first + List.last rest

printfn "%d" (endsSum [ 10; 20; 30; 5 ])
printfn "%d" (endsSum [ 9 ])
printfn "%d" (endsSum [])
