def classifyScore (score : Nat) : String := match eqNat score 100 [
| true. => "perfect"
| false. => match geNat score 80 [
  | true. => "strong"
  | false. => match geNat score 60 [
    | true. => "passing"
    | false. => "retry"
    ]
  ]
]
