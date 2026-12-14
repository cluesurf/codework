# Validate with: cwltool --validate lint-demo.cwl
cwlVersion: v1.2
class: ExpressionTool
requirements:
  InlineJavascriptRequirement: {}
inputs:
  flag: boolean
  temp:
    type: int
    default: 5
outputs:
  ready: boolean
expression: "${ return { ready: inputs.flag === true }; }"
