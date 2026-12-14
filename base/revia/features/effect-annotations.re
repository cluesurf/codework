re 0.1 compact
unit @effects_demo

type @DivZero = record { message: text.utf8 }

fn @add_exact(%a: int, %b: int) -> int effect {} {
  return %a + %b
}

fn @divide_safe(%a: int, %b: int) -> result<int, @DivZero> effect { @RaisesDivZero } {
  if %b == 0 {
    return err(@DivZero { message: "division by zero" })
  }
  return ok(%a / %b)
}
