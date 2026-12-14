cwlVersion: v1.2
class: ExpressionTool
requirements:
  InlineJavascriptRequirement: {}
inputs:
  address:
    type: string
    default: |
      Line 1
      Line 2
outputs:
  has_break: boolean
expression: "${ return { has_break: inputs.address.indexOf('\n') !== -1 }; }"
