sub blockScopeDemo {
    my Int $total = 10;
    my Int $inner-total = 0;
    {
        my Int $total = 25;
        $inner-total = $total;
    }
    ($inner-total, $total)
}

say blockScopeDemo().join(', ');
