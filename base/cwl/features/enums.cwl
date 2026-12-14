cwlVersion: v1.2
class: ExpressionTool
requirements:
  InlineJavascriptRequirement: {}
inputs:
  light:
    type:
      type: enum
      name: TrafficLight
      symbols: [Red, Yellow, Green]
outputs:
  next: string
expression: |
  ${
    var table = { Red: "Green", Green: "Yellow", Yellow: "Red" };
    return { next: table[inputs.light] };
  }
