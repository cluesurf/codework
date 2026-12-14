// Blank() is Power Fx's dedicated null value for absent references
nickname = Blank();

displayName(name: Text): Text =
    If(IsBlank(name), "guest", name);

absentResult = displayName(nickname); // "guest"
presentResult = displayName("Ada");   // "Ada"
zeroIsNotBlank = IsBlank(0);          // false
