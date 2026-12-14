module [Money, make_money, add_money, scale_money]

# `Dec` stores fixed-point 128-bit scaled integers at 10^-18 resolution.
Money := Dec implements [Eq]

make_money : Dec -> Money
make_money = |amount| @Money(amount)

add_money : Money, Money -> Money
add_money = |@Money(a), @Money(b)| @Money(a + b)

scale_money : Money, Dec -> Money
scale_money = |@Money(amount), factor| @Money(amount * factor)

expect add_money(make_money(12.50dec), make_money(3.75dec)) == make_money(16.25dec)
expect scale_money(make_money(10.00dec), 2dec) == make_money(20.00dec)
