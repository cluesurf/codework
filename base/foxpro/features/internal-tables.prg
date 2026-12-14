CREATE CURSOR orders (id I, customer C(20), amount N(10, 2))
INDEX ON id TAG pk
INDEX ON customer TAG by_cust

INSERT INTO orders VALUES (1, "Maya", 120.00)
INSERT INTO orders VALUES (2, "Liam", 85.50)
INSERT INTO orders VALUES (3, "Maya", 45.00)

SELECT id, customer, amount ;
  FROM orders ;
  WHERE ALLTRIM(customer) == "Maya" ;
  INTO CURSOR maya_orders
BROWSE
