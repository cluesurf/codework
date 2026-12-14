Invoice
=======

:id: inv-1001
:items:
   - 12.50
   - 7.25

.. admonition:: Schema Validation

   Running ``rst2xml --strict`` validates required fields and
   rejects invoices missing ``:id:`` or containing non-numeric items.
