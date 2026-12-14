% Typed arguments input/output blocks plus %#codegen enforce static types before execution
assert(lineTotal(int64(15), int64(3)) == int64(45));

function total = lineTotal(unitPrice, quantity) %#codegen
    arguments
        unitPrice (1,1) int64
        quantity (1,1) int64
    end
    arguments (Output)
        total (1,1) int64
    end
    total = unitPrice * quantity;
end
