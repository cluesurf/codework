forward
global type n_codework from nonvisualobject
end type
end forward

global type n_codework from nonvisualobject
end type
global n_codework n_codework

forward prototypes
private function long of_hash_word (string as_word, long al_cap)
private function boolean of_entry_less (long al_a, long al_b, string as_words[], long al_counts[])
private subroutine of_merge_sort (long al_lo, long al_hi, ref long al_order[], ref long al_scratch[], string as_words[], long al_counts[])
public subroutine of_count_words (string as_content, long al_top_n, ref string as_out_words[], ref long al_out_counts[], ref long al_out_len, ref longlong all_total, ref long al_unique)
end prototypes

private function long of_hash_word (string as_word, long al_cap);
longlong ll_h = 5381
long ll_i, ll_len
ll_len = Len(as_word)
FOR ll_i = 1 TO ll_len
	ll_h = Mod(ll_h * 33 + AscA(Mid(as_word, ll_i, 1)), 2147483647)
NEXT
return Long(Mod(ll_h, al_cap)) + 1
end function

private function boolean of_entry_less (long al_a, long al_b, string as_words[], long al_counts[]);
IF al_counts[al_a] <> al_counts[al_b] THEN
	return al_counts[al_a] > al_counts[al_b]
END IF
return as_words[al_a] < as_words[al_b]
end function

private subroutine of_merge_sort (long al_lo, long al_hi, ref long al_order[], ref long al_scratch[], string as_words[], long al_counts[]);
long ll_mid, ll_l, ll_r, ll_d, ll_i
IF al_lo >= al_hi THEN RETURN
ll_mid = (al_lo + al_hi) / 2
of_merge_sort(al_lo, ll_mid, al_order, al_scratch, as_words, al_counts)
of_merge_sort(ll_mid + 1, al_hi, al_order, al_scratch, as_words, al_counts)
ll_l = al_lo
ll_r = ll_mid + 1
ll_d = al_lo
DO WHILE ll_l <= ll_mid AND ll_r <= al_hi
	IF of_entry_less(al_order[ll_l], al_order[ll_r], as_words, al_counts) THEN
		al_scratch[ll_d] = al_order[ll_l]
		ll_l += 1
	ELSE
		al_scratch[ll_d] = al_order[ll_r]
		ll_r += 1
	END IF
	ll_d += 1
LOOP
DO WHILE ll_l <= ll_mid
	al_scratch[ll_d] = al_order[ll_l]
	ll_l += 1
	ll_d += 1
LOOP
DO WHILE ll_r <= al_hi
	al_scratch[ll_d] = al_order[ll_r]
	ll_r += 1
	ll_d += 1
LOOP
FOR ll_i = al_lo TO al_hi
	al_order[ll_i] = al_scratch[ll_i]
NEXT
end subroutine

public subroutine of_count_words (string as_content, long al_top_n, ref string as_out_words[], ref long al_out_counts[], ref long al_out_len, ref longlong all_total, ref long al_unique);
long ll_cap = 131072
long ll_slots[]
string ls_words[]
long ll_counts[]
long ll_order[]
long ll_scratch[]
long ll_len, ll_i, ll_ch, ll_idx, ll_slot, ll_lim
string ls_cur = ""
boolean lb_placed

all_total = 0
al_unique = 0
al_out_len = 0
ll_len = Len(as_content)
IF ll_len = 0 THEN RETURN

ll_slots[ll_cap] = 0
FOR ll_i = 1 TO ll_len
	ll_ch = AscA(Mid(as_content, ll_i, 1))
	IF ll_ch >= 65 AND ll_ch <= 90 THEN
		ls_cur += CharA(ll_ch + 32)
	ELSEIF ll_ch >= 97 AND ll_ch <= 122 THEN
		ls_cur += CharA(ll_ch)
	ELSEIF Len(ls_cur) > 0 THEN
		all_total += 1
		ll_idx = of_hash_word(ls_cur, ll_cap)
		lb_placed = FALSE
		DO WHILE NOT lb_placed
			ll_slot = ll_slots[ll_idx]
			IF ll_slot = 0 THEN
				al_unique += 1
				ls_words[al_unique] = ls_cur
				ll_counts[al_unique] = 1
				ll_slots[ll_idx] = al_unique
				lb_placed = TRUE
			ELSEIF ls_words[ll_slot] = ls_cur THEN
				ll_counts[ll_slot] += 1
				lb_placed = TRUE
			ELSE
				ll_idx += 1
				IF ll_idx > ll_cap THEN ll_idx = 1
			END IF
		LOOP
		ls_cur = ""
	END IF
NEXT

IF Len(ls_cur) > 0 THEN
	all_total += 1
	ll_idx = of_hash_word(ls_cur, ll_cap)
	lb_placed = FALSE
	DO WHILE NOT lb_placed
		ll_slot = ll_slots[ll_idx]
		IF ll_slot = 0 THEN
			al_unique += 1
			ls_words[al_unique] = ls_cur
			ll_counts[al_unique] = 1
			ll_slots[ll_idx] = al_unique
			lb_placed = TRUE
		ELSEIF ls_words[ll_slot] = ls_cur THEN
			ll_counts[ll_slot] += 1
			lb_placed = TRUE
		ELSE
			ll_idx += 1
			IF ll_idx > ll_cap THEN ll_idx = 1
		END IF
	LOOP
END IF

IF al_unique = 0 THEN RETURN

ll_order[al_unique] = 0
ll_scratch[al_unique] = 0
FOR ll_i = 1 TO al_unique
	ll_order[ll_i] = ll_i
NEXT
IF al_unique > 1 THEN
	of_merge_sort(1, al_unique, ll_order, ll_scratch, ls_words, ll_counts)
END IF

ll_lim = al_top_n
IF al_unique < ll_lim THEN ll_lim = al_unique
al_out_len = ll_lim
FOR ll_i = 1 TO ll_lim
	as_out_words[ll_i] = ls_words[ll_order[ll_i]]
	al_out_counts[ll_i] = ll_counts[ll_order[ll_i]]
NEXT
end subroutine

on n_codework.create
call super::create
end on

on n_codework.destroy
call super::destroy
end on
