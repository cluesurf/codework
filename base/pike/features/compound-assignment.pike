int call_counter = 0;

int get_index() {
    call_counter += 1;
    return 1;
}

void bump_slot(array(int) counts, function(void:int) select_index) {
    counts[select_index()] += 5;
}

int main() {
    array(int) counts = ({ 10, 20 });
    bump_slot(counts, get_index);
    write("counts=%O calls=%d\n", counts, call_counter);
    return 0;
}
