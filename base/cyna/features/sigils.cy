// Cyna distinguishes pointer categories with sigils: ^ owned, & borrowed, * raw.
fn count_total(): i64 {
    const count: ^i32 = new 2;
    const scores: List<i32> = [10, 20];
    const scores_ref: &List<i32> = &scores;
    const meta: Map<string, i32> = { "active": 1 };
    const meta_ref: &Map<string, i32> = &meta;
    if meta_ref["active"] == 1 {
        return (*count as i64) + scores_ref.len();
    }
    return 0;
}
