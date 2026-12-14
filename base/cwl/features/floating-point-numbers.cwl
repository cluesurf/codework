cwlVersion: v1.2
class: ExpressionTool
requirements:
  InlineJavascriptRequirement: {}
inputs:
  radius:
    type: double
    default: 2.5
outputs:
  area: double
  is_inf: boolean
  nan_neq_nan: boolean
expression: |
  ${
    var area = 3.141592653589793 * inputs.radius * inputs.radius;
    return { area: area, is_inf: !isFinite(1.0 / 0.0), nan_neq_nan: (0.0 / 0.0) !== (0.0 / 0.0) };
  }
