cwlVersion: v1.2
class: ExpressionTool
requirements:
  InlineJavascriptRequirement: {}
inputs:
  small:
    type: int
    default: 127
  port:
    type: int
    default: 65535
  counter:
    type: long
    default: 1000000000000
outputs:
  widths: int[]
expression: "${ return { widths: [4, 4, 8] }; }"
