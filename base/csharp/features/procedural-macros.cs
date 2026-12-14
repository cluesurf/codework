using System.Linq;
using Microsoft.CodeAnalysis;
using Microsoft.CodeAnalysis.CSharp.Syntax;

// C# compile-time AST code generation via a Roslyn Incremental Source Generator.
[Generator]
public sealed class GettersGenerator : IIncrementalGenerator
{
    public void Initialize(IncrementalGeneratorInitializationContext context)
    {
        var structs = context.SyntaxProvider.CreateSyntaxProvider(
            predicate: static (node, _) => node is StructDeclarationSyntax,
            transform: static (syntaxContext, _) => (StructDeclarationSyntax)syntaxContext.Node);

        context.RegisterSourceOutput(structs, static (output, syntax) =>
        {
            var members = syntax.Members
                .OfType<FieldDeclarationSyntax>()
                .SelectMany(field => field.Declaration.Variables.Select(variable =>
                {
                    string name = variable.Identifier.Text;
                    string getter = "Get" + char.ToUpperInvariant(name[0]) + name[1..];
                    return $"    public {field.Declaration.Type} {getter}() => {name};";
                }));
            string source = $"public partial struct {syntax.Identifier.Text}\n{{\n{string.Join("\n", members)}\n}}";
            output.AddSource($"{syntax.Identifier.Text}.Getters.g.cs", source);
        });
    }
}
