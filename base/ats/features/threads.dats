// Compile and link with POSIX pthreads:
//   patscc -O2 -DATS_MEMALLOC_LIBC threads.dats -lpthread -o threads
#include "share/atspre_staload.hats"
staload UN = "prelude/SATS/unsafe.sats"

%{^
#include <pthread.h>
static inline int
spawn_thread (pthread_t *tid, void *(*worker)(void *), void *slot) {
  return pthread_create (tid, NULL, worker, slot);
}
%}

typedef pthread_id = $extype "pthread_t"
typedef sum_slot = @{ items= List0 (int), total= int }

extern fun spawn_thread
  (tid: &pthread_id? >> pthread_id, worker: ptr -> ptr, slot: ptr): int = "mac#spawn_thread"
extern fun join_thread (tid: pthread_id, out: ptr): int = "mac#pthread_join"

fun sum_list (items: List0 (int)): int =
  case+ items of
  | list_nil () => 0
  | list_cons (head, tail) => head + sum_list (tail)

fun sum_worker (raw: ptr): ptr = let
  val slot = $UN.cast{ref (sum_slot)} (raw)
  val current = !slot
  val () = !slot := @{ items= current.items, total= sum_list (current.items) }
in
  the_null_ptr
end

fun threaded_sum (left: List0 (int), right: List0 (int)): int = let
  val left_slot = ref<sum_slot> (@{ items= left, total= 0 })
  val right_slot = ref<sum_slot> (@{ items= right, total= 0 })
  var left_tid: pthread_id
  var right_tid: pthread_id
  val _ = spawn_thread (left_tid, sum_worker, $UN.cast{ptr} (left_slot))
  val _ = spawn_thread (right_tid, sum_worker, $UN.cast{ptr} (right_slot))
  val _ = join_thread (left_tid, the_null_ptr)
  val _ = join_thread (right_tid, the_null_ptr)
in
  (!left_slot).total + (!right_slot).total
end

implement main0 () = let
  val total = threaded_sum ($list{int} (1, 2, 3), $list{int} (4, 5, 6))
  val () = assertloc (total = 21)
in
  println! (total)
end
