set left [expr {3 << 2}]
set arithRight [expr {-16 >> 2}]
set logicRight [expr {(-16 & 0xFFFFFFFF) >> 2}]
puts "$left $arithRight $logicRight"
