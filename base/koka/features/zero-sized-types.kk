pub value type verified
  Verified

pub struct token
  id : int
  proof : verified

pub fun verify-token(tok : token) : int
  match tok.proof
    Verified -> tok.id

pub fun main()
  // Zero-field value types carry static proof with 0 runtime payload bytes.
  val tok = Token(7, Verified)
  println(verify-token(tok))
