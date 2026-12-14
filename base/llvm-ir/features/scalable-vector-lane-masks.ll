; Dynamic active lane mask for scalable vector tail addition
declare <vscale x 4 x i1> @llvm.get.active.lane.mask.nxv4i1.i64(i64, i64)
declare <vscale x 4 x i32> @llvm.masked.load.nxv4i32.p0(ptr, i32 immarg, <vscale x 4 x i1>, <vscale x 4 x i32>)
declare void @llvm.masked.store.nxv4i32.p0(<vscale x 4 x i32>, ptr, i32 immarg, <vscale x 4 x i1>)

define void @maskedAddTail(ptr %dest, ptr %src, i64 %count) {
entry:
  %mask = call <vscale x 4 x i1> @llvm.get.active.lane.mask.nxv4i1.i64(i64 0, i64 %count)
  %va = call <vscale x 4 x i32> @llvm.masked.load.nxv4i32.p0(ptr %dest, i32 4, <vscale x 4 x i1> %mask, <vscale x 4 x i32> zeroinitializer)
  %vb = call <vscale x 4 x i32> @llvm.masked.load.nxv4i32.p0(ptr %src, i32 4, <vscale x 4 x i1> %mask, <vscale x 4 x i32> zeroinitializer)
  %sum = add <vscale x 4 x i32> %va, %vb
  call void @llvm.masked.store.nxv4i32.p0(<vscale x 4 x i32> %sum, ptr %dest, i32 4, <vscale x 4 x i1> %mask)
  ret void
}
