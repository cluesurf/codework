class printable =
  object
    method print_label = "label"
  end

class serializable =
  object
    method to_bytes = [ 1; 2 ]
  end

class document =
  object
    inherit printable
    inherit serializable
  end

let () =
  let doc = new document in
  assert (doc#print_label = "label");
  assert (doc#to_bytes = [ 1; 2 ]);
  print_endline doc#print_label
