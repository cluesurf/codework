.class public Lexample/Hello;
.super Ljava/lang/Object;

# Assemble with `smali assemble` into classes.dex and run on Dalvik/ART
.method public static main([Ljava/lang/String;)V
    .locals 2
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;
    const-string v1, "Hello, Ada!"
    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V
    return-void
.end method
