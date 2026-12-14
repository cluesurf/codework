// Named formula automatically tracks dependencies and recalculates on edit
total = price * quantity;

// Initialize reactive state: total evaluates to 30
initOrder(): Number = {
    Set(price, 10);
    Set(quantity, 3);
    total // 30
};

// Update quantity: total automatically recalculates to 50
updateQuantity(): Number = {
    Set(quantity, 5);
    total // 50
};
