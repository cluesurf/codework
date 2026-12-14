class animal =
  object
    method sound = "..."
  end

class dog =
  object
    inherit animal
    method! sound = "woof"
  end

class cat =
  object
    inherit animal
    method! sound = "meow"
  end

let () =
  let animals : animal list = [ (new dog :> animal); (new cat :> animal) ] in
  let sounds = List.map (fun a -> a#sound) animals in
  assert (sounds = [ "woof"; "meow" ]);
  print_endline (String.concat ", " sounds)
