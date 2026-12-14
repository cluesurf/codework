.. role:: repeat-syntax(code)
   :language: text

Custom Directive Extension
==========================

.. repeat-times:: 3
   :target: total
   :initial: 0

   total = total + 1

Inline custom role: :repeat-syntax:`repeat 3 times do total += 1` sets ``total`` to ``3``.
