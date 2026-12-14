package array_literals_demo is
    type int_array is array (natural range <>) of integer;
    type prime_summary is record
        count : natural;
        first : integer;
        last  : integer;
    end record prime_summary;

    function inspect_primes return prime_summary;
    constant primes_info : prime_summary;
end package array_literals_demo;

package body array_literals_demo is
    function inspect_primes return prime_summary is
        constant primes : int_array(0 to 4) := (2, 3, 5, 7, 11);
    begin
        return (count => primes'length, first => primes(primes'left), last => primes(primes'right));
    end function inspect_primes;

    constant primes_info : prime_summary := inspect_primes;
end package body array_literals_demo;
