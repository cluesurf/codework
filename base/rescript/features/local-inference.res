let summarize = () => {
  let count = 42
  let scores = [1.5, 2.5]
  count + Array.length(scores)
}

let total = summarize()
assert(total == 44)
Console.log(total)
