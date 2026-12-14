OPENQASM 3.0;

def count_primes_up_to_100() -> uint[32] {
    array[bool, 101] composite;
    for uint[32] index in [0:100] {
        composite[index] = false;
    }
    composite[0] = true;
    composite[1] = true;

    for uint[32] factor in [2:10] {
        if (!composite[factor]) {
            uint[32] multiple = factor * factor;
            while (multiple <= 100) {
                composite[multiple] = true;
                multiple += factor;
            }
        }
    }

    uint[32] count = 0;
    for uint[32] candidate in [2:100] {
        if (!composite[candidate]) {
            count += 1;
        }
    }
    return count;
}
