cwlVersion: v1.2
class: ExpressionTool
requirements:
  InlineJavascriptRequirement: {}
inputs:
  unitPrice: int
  quantity: int
outputs:
  total: int
expression: "${ return { total: inputs.unitPrice * inputs.quantity }; }"
