.class public Lexample/Node;
.super Ljava/lang/Object;

.field public next:Lexample/Node;

.method public static collectOrphanCycle()Lexample/Node;
    .locals 3
    new-instance v0, Lexample/Node;
    invoke-direct {v0}, Lexample/Node;-><init>()V
    new-instance v1, Lexample/Node;
    invoke-direct {v1}, Lexample/Node;-><init>()V
    new-instance v2, Lexample/Node;
    invoke-direct {v2}, Lexample/Node;-><init>()V
    iput-object v2, v1, Lexample/Node;->next:Lexample/Node;
    iput-object v1, v2, Lexample/Node;->next:Lexample/Node;
    const/4 v1, 0x0
    const/4 v2, 0x0
    invoke-static {}, Ljava/lang/System;->gc()V
    return-object v0
.end method
