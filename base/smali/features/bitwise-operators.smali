.class public Lexample/Bits;
.super Ljava/lang/Object;

.method public static bitwiseOps()[I
    .locals 7
    const/16 v0, 0xc # 0b1100
    const/16 v1, 0xa # 0b1010
    and-int v2, v0, v1
    or-int v3, v0, v1
    xor-int v4, v0, v1
    xor-int/lit8 v5, v0, 0xf
    const/4 v6, 0x4
    new-array v6, v6, [I
    const/4 v0, 0x0
    aput v2, v6, v0
    const/4 v0, 0x1
    aput v3, v6, v0
    const/4 v0, 0x2
    aput v4, v6, v0
    const/4 v0, 0x3
    aput v5, v6, v0
    return-object v6
.end method
