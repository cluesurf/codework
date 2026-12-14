cwlVersion: v1.2
class: ExpressionTool
requirements:
  InlineJavascriptRequirement: {}
inputs:
  n: int
outputs:
  sign: string
expression: |
  ${
    var label = inputs.n > 0 ? "positive" : (inputs.n < 0 ? "negative" : "zero");
    return { sign: label };
  }
