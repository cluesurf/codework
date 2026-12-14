// Named Book record type with title and pages fields
!Book = !llvm.struct<"Book", (!llvm.ptr, i32)>

module {
  llvm.mlir.global internal constant @sicp("SICP\00") : !llvm.array<5 x i8>

  llvm.func @book_summary() -> (!llvm.ptr, i32) {
    %title = llvm.mlir.addressof @sicp : !llvm.ptr
    %pages = llvm.mlir.constant(657 : i32) : i32
    %empty = llvm.mlir.undef : !Book
    %with_title = llvm.insertvalue %title, %empty[0] : !Book
    %book = llvm.insertvalue %pages, %with_title[1] : !Book
    %out_title = llvm.extractvalue %book[0] : !Book
    %out_pages = llvm.extractvalue %book[1] : !Book
    llvm.return %out_title, %out_pages : !llvm.ptr, i32
  }
}
