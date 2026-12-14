%{
type binary_operator =
  | Add
  | Sub
  | Mul
  | Div

type expression =
  | Number of float
  | Identifier of string
  | Neg of expression
  | Binary of binary_operator * expression * expression
  | Let of string * expression * expression
  | Call of string * expression list
%}

%token LPAREN RPAREN
%token LET CALL NEG
%token PLUS MINUS STAR SLASH
%token <float> NUMBER
%token <string> IDENT
%token EOF

%start <expression> program

%%

program:
  | expr = expression; EOF { expr }

expression:
  | value = NUMBER { Number value }
  | name = IDENT { Identifier name }
  | LPAREN; NEG; operand = expression; RPAREN { Neg operand }
  | LPAREN; operator = binary_operator; left = expression; right = expression; RPAREN {
      Binary (operator, left, right)
    }
  | LPAREN; LET; name = IDENT; bound = expression; body = expression; RPAREN {
      Let (name, bound, body)
    }
  | LPAREN; CALL; callee = IDENT; arguments = nonempty_list(expression); RPAREN {
      Call (callee, arguments)
    }

binary_operator:
  | PLUS  { Add }
  | MINUS { Sub }
  | STAR  { Mul }
  | SLASH { Div }
