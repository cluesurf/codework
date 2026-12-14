cwlVersion: v1.2
class: ExpressionTool
requirements:
  InlineJavascriptRequirement: {}
inputs:
  values:
    type: int[]
    default: [1, 2, 3, 4]
outputs:
  slice_sum: int
  updated: int[]
expression: |
  ${
    var sum = inputs.values.reduce(function(a, b) { return a + b; }, 0);
    return { slice_sum: sum, updated: inputs.values.concat([5]) };
  }
