let apply_twice fn value = fn (fn value)

let result = apply_twice (fun x -> x + 3) 4
