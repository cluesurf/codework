proc activeValue(): int =
  #[
    let outerDisabled = 10
    #[
      let innerDisabled = outerDisabled + 5
    ]#
    still inside outer comment
  ]#
  42

echo activeValue()
