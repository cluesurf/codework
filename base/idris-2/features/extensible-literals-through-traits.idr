module ExtensibleLiteralsThroughTraits

record Email where
  constructor MkEmail
  raw : String

FromString Email where
  fromString = MkEmail

contact : Email
contact = "ada@example.org"

addressText : String
addressText = contact.raw
