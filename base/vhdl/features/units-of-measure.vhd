package units_of_measure_demo is
    type distance is range 0 to 1_000_000 units
        mm;
        m = 1000 mm;
    end units distance;

    constant span      : distance := 100 m;
    constant elapsed   : time     := 10 sec;
    constant speed_mps : real     := real(span / 1 m) / real(elapsed / 1 sec);
    -- Adding `5 m + 2 sec` is rejected at compile time as a unit mismatch.
end package units_of_measure_demo;
