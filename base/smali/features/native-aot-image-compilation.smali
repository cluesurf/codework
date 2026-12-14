.class public Lexample/HelloAot;
.super Ljava/lang/Object;

# Compiled ahead of time from DEX to native ELF/OAT image by ART `dex2oat`
.method public static main([Ljava/lang/String;)V
    .locals 2
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;
    const-string v1, "Hello, Ada!"
    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V
    return-void
.end method
