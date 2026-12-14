; Sigils distinguish comdat ($), globals (@), and local SSA registers (%)
$meta = comdat any
@scores = global [2 x i32] [i32 10, i32 20], comdat($meta)

%Meta = type { i32 }

define i32 @totalCount() {
entry:
  %meta = insertvalue %Meta undef, i32 1, 0
  %active = extractvalue %Meta %meta, 0
  %count = add i32 2, 0
  %len = add i32 2, 0
  %total = add i32 %count, %len
  %check = icmp eq i32 %active, 1
  %res = select i1 %check, i32 %total, i32 0
  ret i32 %res
}
