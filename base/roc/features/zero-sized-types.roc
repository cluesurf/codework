module [Verified, Token, verify_token]

# Single-tag union with no payload compiles away to 0 bytes at runtime.
Verified : [Verified]

Token : { id : U64, proof : Verified }

verify_token : Token -> U64
verify_token = |{ id, proof: Verified }|
    id

expect verify_token({ id: 7, proof: Verified }) == 7
