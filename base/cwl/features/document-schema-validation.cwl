cwlVersion: v1.2
class: CommandLineTool
requirements:
  SchemaDefRequirement:
    types:
      - name: Invoice
        type: record
        fields:
          - name: id
            type: string
          - name: items
            type: { type: array, items: double }
inputs:
  invoice:
    type: Invoice
baseCommand: [echo, valid]
outputs:
  out:
    type: stdout
