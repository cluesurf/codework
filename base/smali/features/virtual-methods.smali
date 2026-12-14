.class public Lexample/Animal;
.super Ljava/lang/Object;

.method public sound()Ljava/lang/String;
    .locals 1
    const-string v0, "..."
    return-object v0
.end method

# Dynamic dispatch uses invoke-virtual on the runtime subclass vtable
.method public static speak(Lexample/Animal;)Ljava/lang/String;
    .locals 1
    invoke-virtual {p0}, Lexample/Animal;->sound()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
