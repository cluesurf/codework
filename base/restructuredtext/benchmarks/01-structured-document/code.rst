Prime Sieve Summary
===================

Bounds: 2 <= n < 1000000 & limit > 1.

.. list-table:: Benchmark Results
   :header-rows: 1
   :widths: 20 20 25 15
   :class: benchmark-table numeric-columns

   * - Language
     - Median (us)
     - Peak Memory (KB)
     - Status
   * - Rust
     - 3,369
     - 2,976
     - pass
   * - Go
     - 7,840
     - 6,144
     - pass
   * - Python
     - 84,210
     - 14,336
     - pass

.. code:: rust

   for prime in 2..limit {
       if prime * prime <= limit && limit > 1 {
           mark_multiples(prime, limit);
       }
   }

.. math::

   T(n) = O(n \log \log n)
