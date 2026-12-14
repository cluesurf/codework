type
  SecretCounter* = ref object
    count: int # Unexported fields (without `*`) are private to this module.

proc newSecretCounter*(): SecretCounter =
  SecretCounter(count: 0)

proc next*(counter: SecretCounter): int =
  inc counter.count
  counter.count

let counter = newSecretCounter()
echo counter.next()
echo counter.next()
