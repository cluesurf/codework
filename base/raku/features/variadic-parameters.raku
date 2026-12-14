sub sumAll(*@values --> Int) {
    [+] 0, |@values
}

say sumAll(1, 2, 3, 4);
say sumAll();
