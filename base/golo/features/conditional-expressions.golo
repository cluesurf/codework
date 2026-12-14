module demo.ConditionalExpressions

function classifyTemp = |temp| {
  let tier = match {
    when temp >= 30 then "hot"
    when temp >= 15 then "mild"
    otherwise "cold"
  }
  return tier
}

function main = |args| {
  println([classifyTemp(32), classifyTemp(20), classifyTemp(5)])
}
