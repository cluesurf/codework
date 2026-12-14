letter := 'A';
omegaBytes := List("Ω", INT_CHAR);
omegaCode := ((omegaBytes[1] mod 32) * 64) + (omegaBytes[2] mod 64);

Print(IsChar(letter), " ", INT_CHAR(letter), "\n");
Print(omegaCode, "\n");
