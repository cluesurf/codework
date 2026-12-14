$version: "2.0"

// Run official static linter: smithy validate
namespace example.lint

metadata validators = [
    {
        name: "EmitEachSelector"
        id: "RequireOperationDocs"
        message: "Operations must include documentation comments."
        configuration: {
            selector: "operation :not([trait|documentation])"
        }
    }
]

/// Documented operation satisfies RequireOperationDocs.
operation CheckStatus {
    output := { @required ok: Boolean }
}
