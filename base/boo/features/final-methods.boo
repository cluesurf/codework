class TokenIssuer:
    final def algorithm() as string:
        return "SHA-256"

    virtual def label() as string:
        return "base"

class CustomIssuer(TokenIssuer):
    override def label() as string:
        return "custom"
    # override def algorithm() as string:  # compile error: cannot override final method

issuer = CustomIssuer()
print("$(issuer.label()): $(issuer.algorithm())")  # custom: SHA-256
