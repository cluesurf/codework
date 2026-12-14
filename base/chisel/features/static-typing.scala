import chisel3._

def lineTotal(unitPrice: Int, quantity: Int): Int = unitPrice * quantity

val total: Int = lineTotal(15, 3)
