type renderable =
  | Pack : { value : 'a; render : 'a -> string } -> renderable

type text_node = { text : string }
type number_node = { number : int }

let render_all items =
  List.map (fun (Pack { value; render }) -> render value) items

let () =
  let nodes =
    [
      Pack { value = { text = "hi" }; render = (fun n -> n.text) };
      Pack { value = { number = 9 }; render = (fun n -> string_of_int n.number) };
    ]
  in
  let rendered = render_all nodes in
  assert (rendered = [ "hi"; "9" ]);
  print_endline (String.concat ", " rendered)
