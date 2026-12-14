module array_literals;
    initial begin
        automatic int primes[] = '{2, 3, 5, 7, 11};
        $display("(%0d, %0d, %0d)",
                 primes.size(), primes[0], primes[primes.size() - 1]);
    end
endmodule
