token_issuer := class:
    Algorithm<final>() : string =
        "SHA-256"

    Label() : string =
        "base"

custom_issuer := class(token_issuer):
    Label<override>() : string =
        "custom"

    # Overriding Algorithm<final> here is rejected at compile time.

RunFinalMethods() : tuple(string, string) =
    Issuer := custom_issuer{}
    (Issuer.Algorithm(), Issuer.Label())
