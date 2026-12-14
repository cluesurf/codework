.class public Lexample/Geometry;
.super Ljava/lang/Object;

.method public static circleArea(D)D
    .locals 2
    const-wide v0, 0x400921fb54442d18L # 3.141592653589793
    mul-double/2addr v0, p0
    mul-double/2addr v0, p0
    return-wide v0
.end method

.method public static specialInfinity()D
    .locals 4
    const-wide/high16 v0, 0x3ff0000000000000L # 1.0
    const-wide/16 v2, 0x0
    div-double/2addr v0, v2
    return-wide v0
.end method
