[dynamicDemo() : integer ->
  let slot:any := 10 in
    (let num := (slot as integer) + 5 in
       (slot := "ten",
        num + length(slot as string)))]
