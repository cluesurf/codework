# Execute directly without compilation: cwltool hello.cwl
cwlVersion: v1.2
class: CommandLineTool
baseCommand: [echo, "Hello, Ada!"]
inputs: {}
outputs:
  greeting:
    type: stdout
