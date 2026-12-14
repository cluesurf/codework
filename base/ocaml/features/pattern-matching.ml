let classify_score = function
  | 100 -> "perfect"
  | score when score >= 80 && score <= 99 -> "strong"
  | score when score >= 60 && score <= 79 -> "passing"
  | _ -> "retry"

let () =
  List.iter
    (fun s -> Printf.printf "%d -> %s\n" s (classify_score s))
    [100; 88; 65; 42]
