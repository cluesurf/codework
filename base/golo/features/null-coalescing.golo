module demo.NullCoalescing

function resolveTimeout = |timeout| -> timeout orIfNull 30

function main = |args| {
  println([resolveTimeout(null), resolveTimeout(0), resolveTimeout(15)])
}
