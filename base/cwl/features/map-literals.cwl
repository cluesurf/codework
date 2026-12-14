cwlVersion: v1.2
class: ExpressionTool
requirements:
  InlineJavascriptRequirement: {}
inputs:
  ports:
    type: Any
    default: { http: 80, https: 443, ssh: 22 }
outputs:
  https_port: int
expression: "${ return { https_port: inputs.ports['https'] }; }"
