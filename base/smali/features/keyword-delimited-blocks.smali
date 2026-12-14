.class public Lexample/Classify;
.super Ljava/lang/Object;

# Methods and directives open with .method and close with .end method
.method public static classifySign(I)Ljava/lang/String;
    .locals 1
    if-lez p0, :not_pos
    const-string v0, "positive"
    return-object v0
:not_pos
    if-eqz p0, :zero
    const-string v0, "negative"
    return-object v0
:zero
    const-string v0, "zero"
    return-object v0
.end method
