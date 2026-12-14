% Built-in Complex_Type using imaginary literals (i) and complex arithmetic
variable first = 3.0 + 4.0i;
variable second = 1.0 - 2.0i;

variable total = first + second;
variable prod = first * second;
variable mag = abs(first);

vmessage("sum  = %g + %gi", Real(total), Imag(total));
vmessage("prod = %g + %gi", Real(prod), Imag(prod));
vmessage("abs  = %.1f", mag);
