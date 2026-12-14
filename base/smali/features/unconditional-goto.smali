.class public Lexample/Workflow;
.super Ljava/lang/Object;

.method public static process(ZZ)I
    .locals 1
    const/4 v0, 0x0
    if-nez p0, :step2
    goto :cleanup
:step2
    if-nez p1, :ok
    goto :cleanup
:ok
    const/4 v0, 0x1
:cleanup
    return v0
.end method
