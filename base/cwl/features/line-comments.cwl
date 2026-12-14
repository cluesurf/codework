# Doubles an input integer and returns 2 * n
cwlVersion: v1.2
class: ExpressionTool
requirements:
  InlineJavascriptRequirement: {}
inputs:
  n: int
outputs:
  result: int
expression: "${ return { result: inputs.n * 2 }; }" # multiply input by 2
