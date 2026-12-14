// Power Fx verifies parameter and return types statically before execution
lineTotal(unitPrice: Number, quantity: Number): Number =
    unitPrice * quantity;

subtotal = lineTotal(15, 3); // 45
// Passing a mismatched argument such as lineTotal("15", 3) is rejected statically
