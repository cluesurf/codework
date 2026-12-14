let recordPing = (): unit => ()

let verifyUnit = (): bool => {
  let done = recordPing()
  done == ()
}

assert(verifyUnit() == true)
Console.log(verifyUnit())
