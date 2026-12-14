def record-ping []: nothing -> nothing {
  null
}

def verify-unit []: nothing -> bool {
  let done: nothing = (record-ping)
  $done == null
}

print (verify-unit)
