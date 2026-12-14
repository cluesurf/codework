% Functions return multiple values directly on the S-Lang evaluation stack
define divmod(dividend, divisor)
{
   return (dividend / divisor, dividend mod divisor);
}

variable quotient, remainder;
(quotient, remainder) = divmod(17, 5);
vmessage("divmod(17, 5) = (%d, %d)", quotient, remainder);
