.class public Lexample/SecretCounter;
.super Ljava/lang/Object;

.field private count:I = 0x0

.method public next()I
    .locals 1
    iget v0, p0, Lexample/SecretCounter;->count:I
    add-int/lit8 v0, v0, 0x1
    iput v0, p0, Lexample/SecretCounter;->count:I
    return v0
.end method
