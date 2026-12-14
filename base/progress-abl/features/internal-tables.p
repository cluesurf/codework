/* TEMP-TABLE values maintain in-memory primary and secondary B-tree indexes */
DEFINE TEMP-TABLE ttOrder NO-UNDO
    FIELD id       AS INTEGER
    FIELD customer AS CHARACTER
    FIELD amount   AS DECIMAL
    INDEX idxPrimary  IS PRIMARY UNIQUE id
    INDEX idxCustomer customer.

CREATE ttOrder. ASSIGN ttOrder.id = 1 ttOrder.customer = "Ada"  ttOrder.amount = 40.
CREATE ttOrder. ASSIGN ttOrder.id = 2 ttOrder.customer = "Maya" ttOrder.amount = 75.
CREATE ttOrder. ASSIGN ttOrder.id = 3 ttOrder.customer = "Maya" ttOrder.amount = 25.

FOR EACH ttOrder USE-INDEX idxCustomer WHERE ttOrder.customer = "Maya" NO-LOCK:
    PUT UNFORMATTED STRING(ttOrder.id) ":" ttOrder.customer ":" STRING(ttOrder.amount) SKIP.
END.
