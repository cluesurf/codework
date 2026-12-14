cwlVersion: v1.2
class: ExpressionTool
requirements:
  InlineJavascriptRequirement: {}
inputs:
  a: int
  b: int
outputs:
  sum: int
expression: |
  ${
    function addFast(x, y) { return x + y; }
    return { sum: addFast(inputs.a, inputs.b) };
  }
