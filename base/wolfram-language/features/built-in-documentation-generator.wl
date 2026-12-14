(* Build searchable HTML reference pages from ::usage docs with PacletTools:
   Needs["PacletTools`"];
   PacletDocumentationBuild["hello-demo", "HTML"] *)
addTax::usage = "addTax[price, rate] returns price increased by fractional tax rate.";
addTax[price_?NumericQ, rate_?NumericQ] := price * (1 + rate);

Print[addTax[100, 0.08]];            (* 108. *)
Print[Information[addTax, "Usage"]];
