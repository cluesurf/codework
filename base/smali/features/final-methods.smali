.class public Lexample/TokenIssuer;
.super Ljava/lang/Object;

# DEX verifier rejects any subclass overriding a final method
.method public final algorithm()Ljava/lang/String;
    .locals 1
    const-string v0, "SHA-256"
    return-object v0
.end method

.method public label()Ljava/lang/String;
    .locals 1
    const-string v0, "default"
    return-object v0
.end method
