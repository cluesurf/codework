cwlVersion: v1.2
class: ExpressionTool
requirements:
  InlineJavascriptRequirement: {}
  NetworkAccess:
    networkAccess: false
inputs:
  host: { type: string, default: "api.local" }
  port: { type: int, default: 8080 }
  workers: { type: int, default: 4 }
outputs:
  service_config: Any
expression: "${ return { service_config: { host: inputs.host, port: inputs.port, workers: inputs.workers } }; }"
