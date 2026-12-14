cwlVersion: v1.2
class: CommandLineTool
baseCommand: [echo]
inputs:
  name:
    type: string
    default: Ada
  unreadCount:
    type: int
    default: 3
arguments:
  - valueFrom: "Hello, $(inputs.name) ($(inputs.unreadCount) unread)"
outputs:
  status:
    type: stdout
