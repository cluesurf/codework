EnableExplicit

Dim values.i(3)
values(0) = 10 : values(1) = 20 : values(2) = 30 : values(3) = 40

Define *ptr = @values(0)
Define *third.Integer = *ptr + 2 * SizeOf(Integer)
Define *fourth = *ptr + 3 * SizeOf(Integer)

Debug *third\i
Debug (*fourth - *ptr) / SizeOf(Integer)
