library ieee;
use ieee.fixed_pkg.all;

package fixed_point_demo is
    -- Library ieee.fixed_pkg provides deterministic binary fixed-point arithmetic.
    subtype money_t is ufixed(10 downto -7);

    constant price_a : money_t := to_ufixed(12.50, 10, -7);
    constant price_b : money_t := to_ufixed(3.75, 10, -7);
    constant total   : money_t := resize(price_a + price_b, 10, -7); -- 16.25
    constant doubled : money_t := resize(to_ufixed(10.00, 10, -7) * to_ufixed(2.0, 2, 0), 10, -7); -- 20.00
end package fixed_point_demo;
