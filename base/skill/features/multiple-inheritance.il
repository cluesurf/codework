; Document inherits methods from both Printable and Serializable
defclass(Printable () ())
defclass(Serializable () ())
defclass(Document (Printable Serializable) ())

defgeneric(printLabel (obj))
defmethod(printLabel ((obj Printable)) "label")

defgeneric(toBytes (obj))
defmethod(toBytes ((obj Serializable)) list(1 2))

let((doc makeInstance('Document))
  printf("%s %L\n" printLabel(doc) toBytes(doc))
)
