cwlVersion: v1.2
class: ExpressionTool
requirements:
  InlineJavascriptRequirement: {}
inputs:
  greeting:
    type: string
    default: "Hello, \"world\"\n"
outputs:
  ends_with_lf: boolean
expression: "${ return { ends_with_lf: inputs.greeting.endsWith('\n') }; }"
