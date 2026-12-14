using System;
using System.Collections;

namespace Demo;

struct User
{
    public int id;
    public StringView name;

    [Comptime, OnCompile(.TypeInit)]
    public static void GenerateFieldMeta()
    {
        let names = scope List<StringView>();
        for (let field in typeof(Self).GetFields(.Instance | .Public))
            names.Add(field.Name);

        let code = scope String();
        code.AppendF("public static StringView[{}] FieldNames = .(", names.Count);
        for (int i = 0; i < names.Count; i++)
        {
            if (i > 0) code.Append(", ");
            code.AppendF("\"{}\"", names[i]);
        }
        code.Append(");");
        Compiler.EmitTypeBody(typeof(Self), code);
    }
}

class Program
{
    public static void Main()
    {
        Console.WriteLine("count={}", User.FieldNames.Count); // 2
        Console.WriteLine("{}, {}", User.FieldNames[0], User.FieldNames[1]); // id, name
    }
}
