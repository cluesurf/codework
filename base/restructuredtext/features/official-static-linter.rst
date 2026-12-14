Static Linter Example
=====================

.. _unused-target:

.. code-block:: python

   def check(flag):
       temp = 5
       return flag == True

.. Run ``rstcheck --strict`` and ``doc8`` to report unused targets
.. and malformed directives with exact line numbers.
