let activeValue () =
    (* Outer block comment around disabled code
       (* Inner block comment: let disabled = 10 + 20 *)
       Still commented out until the outer delimiter closes *)
    42

printfn "%d" (activeValue ())
