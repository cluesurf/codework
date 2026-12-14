re 0.1 compact
unit @ledger

// Store-only resource: cannot be copied or silently dropped.
type @Coin = resource(store) {
  value: int
}

fn @merge_coins(%a: @Coin, %b: @Coin) -> @Coin {
  %total = %a.value + %b.value
  consume %a
  consume %b
  return @Coin { value: %total }
}
