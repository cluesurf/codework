def firstOrDefault (items : List α) (fallback : α) : α :=
  match items with
  | x :: _ => x
  | [] => fallback

def firstNumber : Nat := firstOrDefault [10, 20] 0
def firstLabel : String := firstOrDefault [] "none"
