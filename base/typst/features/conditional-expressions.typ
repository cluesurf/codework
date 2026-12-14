#let classify(temperature) = {
  let tier = if temperature >= 30 {
    "hot"
  } else if temperature >= 15 {
    "mild"
  } else {
    "cold"
  }
  tier
}

#assert.eq(classify(32), "hot")
#assert.eq(classify(20), "mild")
#assert.eq(classify(5), "cold")
