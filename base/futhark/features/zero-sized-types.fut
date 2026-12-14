-- Empty records carry static marker types while occupying zero bytes at runtime.
type verified = {}
type token = {id: i64, proof: verified}

def verify_token (tok: token) : i64 =
  let {} = tok.proof
  in tok.id

entry main : i64 =
  verify_token {id = 7, proof = {}}
