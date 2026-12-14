% S-Lang supports named word infix operators (mod, xor, shl, shr) and custom infix operator overloading
typedef struct { value } Factor_Type;

define divides(a, b)
{
   return (b mod a) == 0;
}

private define factor_divides_op(left, right)
{
   return divides(left.value, right.value);
}

__add_binary("/", Char_Type, &factor_divides_op, Factor_Type, Factor_Type);

define make_factor(n)
{
   variable f = @Factor_Type;
   f.value = n;
   return f;
}

vmessage("3 divides 12 = %d", make_factor(3) / make_factor(12));
vmessage("5 divides 12 = %d", make_factor(5) / make_factor(12));
