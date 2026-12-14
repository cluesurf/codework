import kdrag as kd
import kdrag.smt as smt

unit_price, quantity = smt.Ints("unit_price quantity")
line_total = kd.define("line_total", [unit_price, quantity], unit_price * quantity)

checked = kd.prove(line_total(15, 3) == 45, by=[line_total.defn])
assert checked.thm.eq(line_total(15, 3) == 45)
