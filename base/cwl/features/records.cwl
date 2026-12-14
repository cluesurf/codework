cwlVersion: v1.2
class: ExpressionTool
requirements:
  InlineJavascriptRequirement: {}
  SchemaDefRequirement:
    types:
      - name: Book
        type: record
        fields:
          title: string
          pages: int
inputs:
  book:
    type: Book
    default: { title: "SICP", pages: 657 }
outputs:
  summary: string
expression: "${ return { summary: inputs.book.title + ' (' + inputs.book.pages + ' pages)' }; }"
