comment ASCII word frequency counter with open-addressed hashing and quicksort;
procedure run word frequency(top limit);
value top limit;
integer top limit;
begin
  integer table size, max entries, arena limit, max word;
  table size := 131072;
  max entries := 65536;
  arena limit := 1048576;
  max word := 256;

  begin
    integer array slots[0:table size - 1];
    integer array entry offset[1:max entries];
    integer array entry length[1:max entries];
    integer array entry count[1:max entries];
    integer array arena[1:arena limit];
    integer array word buf[1:max word];
    integer array order[1:max entries];
    integer array stack lo[1:64];
    integer array stack hi[1:64];
    integer unique count, total words, arena used, word len;
    integer ch, i, j, k, h, slot, ent, match, cmp res;
    integer stack top, lo, hi, qi, qj, mid, pivot, tmp, out limit;
    Boolean done;

    procedure print int(val);
    value val;
    integer val;
    begin
      integer array digits[1:20];
      integer len, q, r, d;
      if val = 0 then
        outstring(1, "0")
      else
      begin
        len := 0;
        q := val;
        for q := q while q > 0 do
        begin
          r := q - (q % 10) * 10;
          len := len + 1;
          digits[len] := r;
          q := q % 10
        end;
        for d := len step -1 until 1 do
          outchar(1, "0123456789", digits[d] + 1)
      end
    end;

    procedure record word;
    begin
      integer idx, probe, off;
      total words := total words + 1;
      h := 5381;
      for k := 1 step 1 until word len do
      begin
        h := h * 33 + word buf[k];
        if h < 0 then h := -h;
        h := h - (h % table size) * table size
      end;
      idx := h;
      probe := 0;
      for probe := probe while probe < table size do
      begin
        slot := slots[idx];
        if slot = 0 then
        begin
          unique count := unique count + 1;
          entry offset[unique count] := arena used;
          entry length[unique count] := word len;
          entry count[unique count] := 1;
          for k := 1 step 1 until word len do
            arena[arena used + k] := word buf[k];
          arena used := arena used + word len;
          slots[idx] := unique count;
          probe := table size
        end
        else
        begin
          if entry length[slot] = word len then
          begin
            match := 1;
            off := entry offset[slot];
            for k := 1 step 1 until word len do
              if arena[off + k] != word buf[k] then
              begin
                match := 0;
                k := word len
              end;
            if match = 1 then
            begin
              entry count[slot] := entry count[slot] + 1;
              probe := table size
            end
          end;
          if probe < table size then
          begin
            idx := idx + 1;
            if idx >= table size then idx := 0;
            probe := probe + 1
          end
        end
      end
    end;

    integer procedure compare entries(a, b);
    value a, b;
    integer a, b;
    begin
      integer min len, off a, off b, len a, len b, c, ca, cb, res;
      if entry count[a] > entry count[b] then
        res := -1
      else if entry count[a] < entry count[b] then
        res := 1
      else
      begin
        off a := entry offset[a];
        len a := entry length[a];
        off b := entry offset[b];
        len b := entry length[b];
        min len := if len a < len b then len a else len b;
        res := 0;
        for c := 1 step 1 until min len do
        begin
          ca := arena[off a + c];
          cb := arena[off b + c];
          if ca < cb then
          begin
            res := -1;
            c := min len
          end
          else if ca > cb then
          begin
            res := 1;
            c := min len
          end
        end;
        if res = 0 then
        begin
          if len a < len b then res := -1
          else if len a > len b then res := 1
        end
      end;
      compare entries := res
    end;

    for i := 0 step 1 until table size - 1 do slots[i] := 0;
    unique count := 0;
    total words := 0;
    arena used := 0;
    word len := 0;
    done := false;

    for i := 0 while ! done do
    begin
      inchar(0, "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz", ch);
      if ch < 0 then
        done := true
      else if ch >= 1 & ch <= 26 then
      begin
        if word len < max word then
        begin
          word len := word len + 1;
          word buf[word len] := ch
        end
      end
      else if ch >= 27 & ch <= 52 then
      begin
        if word len < max word then
        begin
          word len := word len + 1;
          word buf[word len] := ch - 26
        end
      end
      else
      begin
        if word len > 0 then
        begin
          record word;
          word len := 0
        end
      end
    end;
    if word len > 0 then record word;

    if unique count > 0 then
    begin
      for i := 1 step 1 until unique count do order[i] := i;
      stack top := 1;
      stack lo[1] := 1;
      stack hi[1] := unique count;
      for stack top := stack top while stack top > 0 do
      begin
        lo := stack lo[stack top];
        hi := stack hi[stack top];
        stack top := stack top - 1;
        for lo := lo while lo < hi do
        begin
          mid := (lo + hi) % 2;
          pivot := order[mid];
          qi := lo;
          qj := hi;
          for qi := qi while qi <= qj do
          begin
            for qi := qi while compare entries(order[qi], pivot) < 0 do qi := qi + 1;
            for qj := qj while compare entries(pivot, order[qj]) < 0 do qj := qj - 1;
            if qi <= qj then
            begin
              tmp := order[qi];
              order[qi] := order[qj];
              order[qj] := tmp;
              qi := qi + 1;
              qj := qj - 1
            end
          end;
          if qj - lo < hi - qi then
          begin
            if lo < qj then
            begin
              stack top := stack top + 1;
              stack lo[stack top] := lo;
              stack hi[stack top] := qj
            end;
            lo := qi
          end
          else
          begin
            if qi < hi then
            begin
              stack top := stack top + 1;
              stack lo[stack top] := qi;
              stack hi[stack top] := hi
            end;
            hi := qj
          end
        end
      end;

      out limit := if top limit < unique count then top limit else unique count;
      for i := 1 step 1 until out limit do
      begin
        ent := order[i];
        for j := 1 step 1 until entry length[ent] do
          outchar(1, "abcdefghijklmnopqrstuvwxyz", arena[entry offset[ent] + j]);
        outstring(1, " ");
        print int(entry count[ent]);
        outstring(1, "\n")
      end
    end;

    outstring(1, "total ");
    print int(total words);
    outstring(1, " unique ");
    print int(unique count);
    outstring(1, "\n")
  end
end;
