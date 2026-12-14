cwlVersion: v1.2
class: ExpressionTool
requirements:
  InlineJavascriptRequirement: {}
inputs:
  primes:
    type: int[]
    default: [2, 3, 5, 7, 11]
outputs:
  summary: int[]
expression: "${ var p = inputs.primes; return { summary: [p.length, p[0], p[p.length - 1]] }; }"
