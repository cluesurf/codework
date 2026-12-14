#define MAX_LEN 4
#define MAX_VAL 4

byte items[MAX_LEN];
byte length = 0;
bool sorted_ok = true;
bool membership_ok = true;

active proctype insert_machine() {
  byte key;
  byte pos;
  byte idx;
  byte v;
  byte prev_counts[MAX_VAL + 1];
  byte next_count;

  do
  :: length < MAX_LEN ->
       d_step {
         if
         :: key = 0 :: key = 1 :: key = 2 :: key = 3 :: key = 4
         fi;

         v = 0;
         do
         :: v <= MAX_VAL ->
              prev_counts[v] = 0;
              idx = 0;
              do
              :: idx < length ->
                   if
                   :: items[idx] == v -> prev_counts[v]++
                   :: else -> skip
                   fi;
                   idx++
              :: else -> break
              od;
              v++
         :: else -> break
         od;

         pos = length;
         do
         :: pos > 0 && items[pos - 1] > key ->
              items[pos] = items[pos - 1];
              pos--
         :: else -> break
         od;
         items[pos] = key;
         length++;

         sorted_ok = true;
         idx = 0;
         do
         :: idx + 1 < length ->
              if
              :: items[idx] > items[idx + 1] -> sorted_ok = false
              :: else -> skip
              fi;
              idx++
         :: else -> break
         od;

         membership_ok = true;
         v = 0;
         do
         :: v <= MAX_VAL ->
              next_count = 0;
              idx = 0;
              do
              :: idx < length ->
                   if
                   :: items[idx] == v -> next_count++
                   :: else -> skip
                   fi;
                   idx++
              :: else -> break
              od;
              if
              :: v == key && next_count != prev_counts[v] + 1 -> membership_ok = false
              :: v != key && next_count != prev_counts[v] -> membership_ok = false
              :: else -> skip
              fi;
              v++
         :: else -> break
         od
       }
  :: length == MAX_LEN ->
       d_step {
         length = 0;
         sorted_ok = true;
         membership_ok = true
       }
  od
}
