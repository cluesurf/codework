cwlVersion: v1.2
class: ExpressionTool
requirements:
  InlineJavascriptRequirement: {}
inputs:
  id:
    type: [int, string]
outputs:
  normalized: string
expression: |
  ${
    var out = typeof inputs.id === "number" ? "#" + inputs.id : "@" + inputs.id;
    return { normalized: out };
  }
