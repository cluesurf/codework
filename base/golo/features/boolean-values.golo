module demo.BooleanValues

function main = |args| {
  let isReady = true
  let hasError = false
  let canProceed = isReady and (not hasError)
  let blocked = (not isReady) or hasError
  println([canProceed, blocked, isReady oftype java.lang.Boolean.class])
}
