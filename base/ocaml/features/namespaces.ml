module Csv = struct
  let format fields = String.concat "," fields
end

module Tsv = struct
  let format fields = String.concat "\t" fields
end

let () =
  assert (Csv.format [ "a"; "b" ] = "a,b");
  assert (Tsv.format [ "a"; "b" ] = "a\tb");
  print_endline (Csv.format [ "a"; "b" ]);
  print_endline (Tsv.format [ "a"; "b" ])
