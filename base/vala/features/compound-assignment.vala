delegate int IndexProvider ();

void bump_slot (int[] counts, IndexProvider get_index) {
    counts[get_index ()] += 5;
}

void main () {
    int[] counts = { 10, 20 };
    int call_counter = 0;

    bump_slot (counts, () => {
        call_counter++;
        return 1;
    });

    assert (counts[1] == 25 && call_counter == 1);
    print ("[%d, %d] calls=%d\n", counts[0], counts[1], call_counter);
}
