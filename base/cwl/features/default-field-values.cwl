cwlVersion: v1.2
class: ExpressionTool
requirements:
  InlineJavascriptRequirement: {}
inputs:
  host:
    type: string
    default: localhost
  port:
    type: int
    default: 8080
  tls:
    type: boolean
    default: false
outputs:
  endpoint: string
expression: "${ return { endpoint: inputs.host + ':' + inputs.port + ' tls=' + inputs.tls }; }"
