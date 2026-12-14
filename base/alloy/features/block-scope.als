pred checkBlockScope {
  let total = 10 {
    let innerTotal = (let total = 25 | total) {
      innerTotal = 25
      total = 10
    }
  }
}

run checkBlockScope for 6 Int
