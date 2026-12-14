Tax Utilities
=============

.. py:function:: addTax(price, rate)

   Compute final price after applying ``rate``.

   :param float price: Base amount before tax.
   :param float rate: Fractional tax rate.
   :returns: ``price * (1 + rate)``.

.. Build HTML API docs with: sphinx-build -b html docs/ docs/_build/html
