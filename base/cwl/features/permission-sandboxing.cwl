cwlVersion: v1.2
class: CommandLineTool
requirements:
  DockerRequirement:
    dockerPull: alpine:3.20
  NetworkAccess:
    networkAccess: false
baseCommand: [cat]
inputs:
  config_file:
    type: File
    inputBinding: { position: 1 }
outputs:
  config_out:
    type: stdout
