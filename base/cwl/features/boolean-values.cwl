cwlVersion: v1.2
class: ExpressionTool
requirements:
  InlineJavascriptRequirement: {}
inputs:
  isReady:
    type: boolean
    default: true
  hasError:
    type: boolean
    default: false
outputs:
  can_run: boolean
  blocked: boolean
expression: "${ return { can_run: inputs.isReady && !inputs.hasError, blocked: !inputs.isReady || inputs.hasError }; }"
