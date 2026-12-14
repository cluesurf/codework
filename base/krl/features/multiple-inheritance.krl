[Printable UNIT Abstract
  <printLabel (LAMBDA (self) "label")>]

[Serializable UNIT Abstract
  <toBytes (LAMBDA (self) (QUOTE (1 2)))>]

[Document UNIT Basic
  <SELF (a Printable) (a Serializable)>]

[ReportDoc UNIT Individual
  <SELF (a Document)>]

(LIST (SEND 'ReportDoc 'printLabel)
      (SEND 'ReportDoc 'toBytes)) ; => ("label" (1 2))
