  PROGRAM
  MAP
  END
Orders QUEUE
id       LONG
customer STRING(20)
amount   DECIMAL(9,2)
       END
i      LONG

  CODE
  Orders.id = 1; Orders.customer = 'Maya'; Orders.amount = 42.50; ADD(Orders, Orders.id)
  Orders.id = 2; Orders.customer = 'Leo';  Orders.amount = 18.00; ADD(Orders, Orders.id)
  Orders.id = 3; Orders.customer = 'Maya'; Orders.amount = 29.00; ADD(Orders, Orders.id)
  SORT(Orders, Orders.customer, Orders.id)
  LOOP i = 1 TO RECORDS(Orders)
    GET(Orders, i)
    IF CLIP(Orders.customer) = 'Maya'
      MESSAGE('Order #' & Orders.id & ': ' & Orders.amount)
    END
  END
