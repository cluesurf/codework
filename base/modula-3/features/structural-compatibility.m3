MODULE StructuralCompatibility;

(* Unbranded types in Modula-3 use structural equivalence, not nominal identity. *)
TYPE
  Labeled = OBJECT
    label: TEXT;
  END;

  Product = Labeled OBJECT
    price: INTEGER;
  END;

  AliasRecord = RECORD
    label: TEXT;
    price: INTEGER;
  END;

PROCEDURE PrintLabel (item: Labeled): TEXT =
BEGIN
  RETURN "Label is " & item.label;
END PrintLabel;

VAR
  tea := NEW (Product, label := "Tea", price := 5);
  sameShape := AliasRecord {label := "Tea", price := 5};
BEGIN
  EVAL PrintLabel (tea);
  EVAL sameShape;
END StructuralCompatibility.
