.class public Lexample/SafeSum;
.super Ljava/lang/Object;

# DEX bytecode verification statically checks register types and array bounds
.method public static sumAndUpdate([I)I
    .locals 4
    const/4 v0, 0x0
    const/4 v1, 0x0
    array-length v2, p0
:loop
    if-ge v1, v2, :mutate
    aget v3, p0, v1
    add-int/2addr v0, v3
    add-int/lit8 v1, v1, 0x1
    goto :loop
:mutate
    const/4 v1, 0x0
    aput v0, p0, v1
    return v0
.end method
