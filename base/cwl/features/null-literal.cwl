cwlVersion: v1.2
class: ExpressionTool
requirements:
  InlineJavascriptRequirement: {}
inputs:
  nickname:
    type: ["null", string]
    default: null
outputs:
  display_name: string
expression: "${ return { display_name: inputs.nickname === null ? 'guest' : inputs.nickname }; }"
