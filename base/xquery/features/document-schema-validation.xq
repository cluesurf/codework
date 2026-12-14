xquery version "3.1";

import schema namespace inv = "https://example.com/invoice" at "invoice.xsd";

let $valid-invoice :=
  <inv:invoice id="INV-100">
    <inv:item>42</inv:item>
  </inv:invoice>
let $missing-id-invoice :=
  <inv:invoice>
    <inv:item>42</inv:item>
  </inv:invoice>
return map {
  "valid": validate strict { $valid-invoice } => exists(),
  "invalid":
    try {
      validate strict { $missing-id-invoice }
    } catch err:XQDY0027 {
      "schema validation error"
    }
}
