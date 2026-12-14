.class public Lexample/Parser;
.super Ljava/lang/Object;

.method public static safeParsePositive(Ljava/lang/String;)I
    .locals 1
:try_start
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result v0
    if-gtz v0, :ok
    new-instance v0, Ljava/lang/IllegalArgumentException;
    invoke-direct {v0}, Ljava/lang/IllegalArgumentException;-><init>()V
    throw v0
:ok
    return v0
:try_end
    .catch Ljava/lang/RuntimeException; {:try_start .. :try_end} :catch_err
:catch_err
    move-exception v0
    const/4 v0, 0x0
    return v0
.end method
