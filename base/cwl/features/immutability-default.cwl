cwlVersion: v1.2
class: ExpressionTool
requirements:
  InlineJavascriptRequirement: {}
inputs:
  base:
    type: int
    default: 10
outputs:
  next_value: int
  counter: int
expression: |
  ${
    var counter = 0;
    counter += 1; counter += 1;
    return { next_value: inputs.base + 5, counter: counter };
  }
