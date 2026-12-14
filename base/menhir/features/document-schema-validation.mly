%{
type invoice = { id : string; items : float list }
%}

%token INVOICE_OPEN INVOICE_CLOSE ITEM_OPEN ITEM_CLOSE EOF
%token <string> ID_ATTR
%token <float> AMOUNT
%start <invoice> document
%%

document:
  | INVOICE_OPEN; id = ID_ATTR; items = nonempty_list(item); INVOICE_CLOSE; EOF {
      { id; items }
    }

item:
  | ITEM_OPEN; amount = AMOUNT; ITEM_CLOSE { amount }
