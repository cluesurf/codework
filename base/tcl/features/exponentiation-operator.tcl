set rightAssoc [expr {2 ** 3 ** 2}]
set unaryFirst [expr {-2 ** 2}]
set grouped [expr {(-2) ** 2}]
puts "right=$rightAssoc neg=$unaryFirst grouped=$grouped"
