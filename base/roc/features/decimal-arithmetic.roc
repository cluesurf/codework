module [sum_tenths, invoice_total]

# `Dec` is Roc's built-in base-10 decimal type with zero binary rounding drift.
sum_tenths : Dec
sum_tenths = 0.1dec + 0.2dec

invoice_total : Dec
invoice_total = 19.99dec * 3dec

expect sum_tenths == 0.3dec
expect invoice_total == 59.97dec
