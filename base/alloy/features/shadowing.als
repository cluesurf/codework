open util/integer

pred checkShadowing {
  let value = "42" {
    value = "42"
    let value = 42 {
      let value = mul[value, 2] {
        value = 84
      }
    }
  }
}

run checkShadowing for 8 Int
