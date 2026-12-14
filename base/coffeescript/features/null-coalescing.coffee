resolveTimeout = (configured) ->
  configured ? 30

console.log resolveTimeout(null), resolveTimeout(0), resolveTimeout(15)
