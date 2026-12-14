{
module InvoiceSchema where
}
%name validateInvoice
%tokentype { Token }
%monad { Either String }
%error { happyError }
%token
  invoiceOpen  { TokInvoiceOpen }
  invoiceClose { TokInvoiceClose }
  idAttr       { TokIdAttr $$ }
  item         { TokItem $$ }
%%
Invoice :: { (String, [Double]) }
Invoice : invoiceOpen idAttr Items invoiceClose { ($2, reverse $3) }

Items :: { [Double] }
Items : item       { [$1] }
      | Items item { $2 : $1 }
{
data Token = TokInvoiceOpen | TokInvoiceClose | TokIdAttr String | TokItem Double

happyError :: [Token] -> Either String a
happyError _ = Left "schema validation failed: expected invoice id and numeric items"
}
