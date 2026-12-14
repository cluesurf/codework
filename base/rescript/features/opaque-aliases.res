module Auth: {
  type token
  let issueToken: string => token
  let tokenPrefix: token => string
} = {
  type token = string
  let issueToken = raw => raw
  let tokenPrefix = t => t->String.slice(~start=0, ~end=3)
}

let token = Auth.issueToken("abc123")
let prefix = Auth.tokenPrefix(token)
// `Auth.tokenPrefix("abc123")` fails at compile time because Auth.token is opaque.

assert(prefix == "abc")
Console.log(prefix)
