; Named struct record type constructed and formatted via extractvalue
%Book = type { ptr, i32 }
@.title = private unnamed_addr constant [5 x i8] c"SICP\00"
@.fmt = private unnamed_addr constant [14 x i8] c"%s (%d pages)\00"
declare i32 @sprintf(ptr, ptr, ...)

define void @formatBook(ptr %out) {
entry:
  %b0 = insertvalue %Book undef, ptr @.title, 0
  %book = insertvalue %Book %b0, i32 657, 1
  %title = extractvalue %Book %book, 0
  %pages = extractvalue %Book %book, 1
  call i32 (ptr, ptr, ...) @sprintf(ptr %out, ptr @.fmt, ptr %title, i32 %pages)
  ret void
}
