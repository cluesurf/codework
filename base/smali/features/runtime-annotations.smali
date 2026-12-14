.class public Lexample/HealthController;
.super Ljava/lang/Object;

.method public healthCheck()Ljava/lang/String;
    .locals 1
    .annotation runtime Lexample/Route;
        path = "/health"
    .end annotation
    const-string v0, "ok"
    return-object v0
.end method
