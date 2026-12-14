type Unit = object

const unitValue = Unit()

proc recordPing(): Unit =
  unitValue

proc verifyUnit(): bool =
  let done = recordPing()
  done == unitValue

echo verifyUnit()
