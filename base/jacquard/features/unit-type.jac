recordPing : () ->{} Unit
recordPing() = ()

verify-unit() = {
  let done = recordPing()
  done == ()
}
