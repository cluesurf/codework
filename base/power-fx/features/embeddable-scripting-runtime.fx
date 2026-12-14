// Embed Microsoft Power Fx in a .NET host via Microsoft.PowerFx.Interpreter:
//   var engine = new RecalcEngine();
//   var result = engine.Eval("With({ left: 6, right: 7 }, left * right)");
//   var answer = ((NumberValue)result).Value; // 42
With(
    {
        left: 6,
        right: 7
    },
    left * right
) // 42
