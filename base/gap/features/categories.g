DeclareCategory("IsFormatting", IsObject);
DeclareOperation("Shouted", [IsString]);

InstallMethod(Shouted, "formatting extension for strings",
    [IsString],
    function(str)
        return Concatenation(UppercaseString(str), "!");
    end);

Print(Shouted("hello"), "\n");
