Benchmark Component and Theme Tokens
====================================

.. role:: status-pass
   :class: status-badge status-pass

.. role:: status-fail
   :class: status-badge status-fail

.. role:: status-empty
   :class: status-badge status-empty

.. |badge-pass| replace:: :status-pass:`pass`
.. |badge-fail| replace:: :status-fail:`fail`
.. |badge-empty| replace:: :status-empty:`empty`

Light and Dark Responsive Tokens
--------------------------------

.. list-table:: Design Tokens
   :header-rows: 1
   :widths: 30 20 20 30

   * - Token
     - Light
     - Dark
     - Responsive Rule
   * - ``--surface-background``
     - ``#ffffff``
     - ``#09090b``
     - All viewports
   * - ``--surface-subtle``
     - ``#f4f4f5``
     - ``#18181b``
     - All viewports
   * - ``--ink-primary``
     - ``#18181b``
     - ``#fafafa``
     - Contrast >= 4.5
   * - ``--panel-padding``
     - ``1rem``
     - ``1.5rem``
     - Expands at 48rem

Populated State
---------------

.. container:: run-list state-populated

   - **Rust** (3,369 us) |badge-pass|
   - **Python** (84,210 us) |badge-fail|

Empty State
-----------

.. container:: empty-state state-empty

   No benchmark runs recorded |badge-empty|
