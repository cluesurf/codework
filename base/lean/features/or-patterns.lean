def isWeekend : String → Bool
  | "Sat" | "Sun" => true
  | _ => false

theorem weekendChecks :
    isWeekend "Sat" = true ∧ isWeekend "Sun" = true ∧ isWeekend "Mon" = false :=
  ⟨rfl, rfl, rfl⟩
