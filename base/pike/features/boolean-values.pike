int main() {
    object is_ready = Val.true;
    object has_error = Val.false;
    int(0..1) can_run = is_ready && !has_error;
    int(0..1) blocked = !is_ready || (3 > 5);
    // In Pike conditions, 0 is false and non-zero integers like 1 are truthy.
    int(0..1) integer_truth = 1 ? 1 : 0;
    write("can_run=%d blocked=%d integer_truth=%d distinct_object=%d\n",
          can_run, blocked, integer_truth, objectp(is_ready));
    return 0;
}
