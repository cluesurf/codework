.class public Lexample/Flags;
.super Ljava/lang/Object;

.method public static evaluateFlags()Z
    .locals 3
    const/4 v0, 0x1 # isReady = true (Z)
    const/4 v1, 0x0 # hasError = false (Z)
    xor-int/lit8 v2, v1, 0x1
    and-int/2addr v0, v2
    return v0
.end method
