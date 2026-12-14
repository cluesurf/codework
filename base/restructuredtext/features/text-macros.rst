.. |MAX_EXPR| replace:: ``(((a) > (b)) ? (a) : (b))``
.. |MAX_10_25| replace:: 25
.. |MAX_7_6| replace:: 7

Text Substitutions
==================

``MAX_VALUE(a, b)`` expands to |MAX_EXPR|.

- ``MAX_VALUE(10, 25)`` -> |MAX_10_25|
- ``MAX_VALUE(3 + 4, 6)`` -> |MAX_7_6|
