.class public Lexample/Shifts;
.super Ljava/lang/Object;

.method public static shiftDemo()[I
    .locals 6
    const/4 v0, 0x3
    shl-int/lit8 v1, v0, 0x2   # 3 << 2 = 12
    const/16 v2, -0x10
    shr-int/lit8 v3, v2, 0x2   # -16 >> 2 = -4
    ushr-int/lit8 v4, v2, 0x2  # -16 >>> 2 = 1073741820
    const/4 v5, 0x3
    new-array v5, v5, [I
    const/4 v0, 0x0
    aput v1, v5, v0
    const/4 v0, 0x1
    aput v3, v5, v0
    const/4 v0, 0x2
    aput v4, v5, v0
    return-object v5
.end method
