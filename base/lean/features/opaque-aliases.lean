namespace Auth
  structure Token where
    private mk ::
    private raw : String

  def issueToken (raw : String) : Token :=
    Token.mk raw

  def tokenPrefix (token : Token) : String :=
    (token.raw.take 3).toString
end Auth

def issued : Auth.Token := Auth.issueToken "abc123"
def prefixText : String := Auth.tokenPrefix issued
-- Passing `"abc123"` directly to `Auth.tokenPrefix` is a compile-time type error.
