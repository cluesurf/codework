def firstOrDefault {T : Type} (items : List T) (fallback : T) : T :=
  match items with
  | first :: _ => first
  | [] => fallback

#eval firstOrDefault [10, 20] 0
#eval firstOrDefault ([] : List String) "none"
