let clamp_int v lo hi =
  if v < lo then lo else if v > hi then hi else v

let run_parallel_rows total_rows workers fn =
  let tc = max 1 (min workers total_rows) in
  if tc <= 1 then
    fn 0 0 total_rows
  else begin
    let rows_per_chunk = (total_rows + tc - 1) / tc in
    let threads = ref [] in
    for c = 0 to tc - 1 do
      let y0 = c * rows_per_chunk in
      let y1 = min total_rows (y0 + rows_per_chunk) in
      if y0 < total_rows then
        threads := Thread.create (fun () -> fn c y0 y1) () :: !threads
    done;
    List.iter Thread.join !threads
  end

let process_image raw in_w in_h data_offset out_w out_h workers =
  let in_count = in_w * in_h in
  let gray = Array.make in_count 0.0 in
  for i = 0 to in_count - 1 do
    let p = data_offset + i * 3 in
    let r = float_of_int (Char.code (String.unsafe_get raw p)) in
    let g = float_of_int (Char.code (String.unsafe_get raw (p + 1))) in
    let b = float_of_int (Char.code (String.unsafe_get raw (p + 2))) in
    gray.(i) <- 0.299 *. r +. 0.587 *. g +. 0.114 *. b
  done;

  let out_count = out_w * out_h in
  let resized = Array.make out_count 0.0 in
  let in_wf = float_of_int (in_w - 1) in
  let in_hf = float_of_int (in_h - 1) in
  let out_wf = float_of_int (out_w - 1) in
  let out_hf = float_of_int (out_h - 1) in

  run_parallel_rows out_h workers (fun _chunk y_start y_end ->
      for dy = y_start to y_end - 1 do
        let sy = if out_h > 1 then float_of_int dy *. in_hf /. out_hf else 0.0 in
        let y0 = int_of_float (floor sy) in
        let y1 = min (y0 + 1) (in_h - 1) in
        let fy = sy -. float_of_int y0 in
        let one_minus_fy = 1.0 -. fy in
        let row0 = y0 * in_w in
        let row1 = y1 * in_w in
        let out_row = dy * out_w in
        for dx = 0 to out_w - 1 do
          let sx = if out_w > 1 then float_of_int dx *. in_wf /. out_wf else 0.0 in
          let x0 = int_of_float (floor sx) in
          let x1 = min (x0 + 1) (in_w - 1) in
          let fx = sx -. float_of_int x0 in
          let one_minus_fx = 1.0 -. fx in
          let v00 = gray.(row0 + x0) in
          let v10 = gray.(row0 + x1) in
          let v01 = gray.(row1 + x0) in
          let v11 = gray.(row1 + x1) in
          resized.(out_row + dx) <-
            (one_minus_fx *. one_minus_fy *. v00)
            +. (fx *. one_minus_fy *. v10)
            +. (one_minus_fx *. fy *. v01)
            +. (fx *. fy *. v11)
        done
      done);

  let weights = [| 1.0; 4.0; 6.0; 4.0; 1.0 |] in
  let blurred = Array.make out_count 0.0 in
  let max_x = out_w - 1 in
  let max_y = out_h - 1 in

  run_parallel_rows out_h workers (fun _chunk y_start y_end ->
      for y = y_start to y_end - 1 do
        let out_row = y * out_w in
        for x = 0 to out_w - 1 do
          let acc = ref 0.0 in
          for kyi = 0 to 4 do
            let sy = clamp_int (y + kyi - 2) 0 max_y in
            let wy = weights.(kyi) in
            let src_row = sy * out_w in
            for kxi = 0 to 4 do
              let sx = clamp_int (x + kxi - 2) 0 max_x in
              acc := !acc +. (resized.(src_row + sx) *. wy *. weights.(kxi))
            done
          done;
          blurred.(out_row + x) <- !acc /. 256.0
        done
      done);

  let edges = Array.make out_count 0.0 in
  let tc = max 1 (min workers out_h) in
  let extrema = Array.make tc (infinity, neg_infinity) in

  run_parallel_rows out_h workers (fun chunk y_start y_end ->
      let lmin = ref infinity in
      let lmax = ref neg_infinity in
      for y = y_start to y_end - 1 do
        let ym1 = clamp_int (y - 1) 0 max_y * out_w in
        let y0 = y * out_w in
        let yp1 = clamp_int (y + 1) 0 max_y * out_w in
        for x = 0 to out_w - 1 do
          let xm1 = clamp_int (x - 1) 0 max_x in
          let xp1 = clamp_int (x + 1) 0 max_x in
          let gx =
            (-.blurred.(ym1 + xm1))
            +. blurred.(ym1 + xp1)
            -. (2.0 *. blurred.(y0 + xm1))
            +. (2.0 *. blurred.(y0 + xp1))
            -. blurred.(yp1 + xm1)
            +. blurred.(yp1 + xp1)
          in
          let gy =
            (-.blurred.(ym1 + xm1))
            -. (2.0 *. blurred.(ym1 + x))
            -. blurred.(ym1 + xp1)
            +. blurred.(yp1 + xm1)
            +. (2.0 *. blurred.(yp1 + x))
            +. blurred.(yp1 + xp1)
          in
          let mag = hypot gx gy in
          edges.(y0 + x) <- mag;
          if mag < !lmin then lmin := mag;
          if mag > !lmax then lmax := mag
        done
      done;
      extrema.(chunk) <- (!lmin, !lmax));

  let min_v = ref infinity in
  let max_v = ref neg_infinity in
  for c = 0 to tc - 1 do
    let lmin, lmax = extrema.(c) in
    if lmin < !min_v then min_v := lmin;
    if lmax > !max_v then max_v := lmax
  done;

  let span = !max_v -. !min_v in
  let pixels = Bytes.create out_count in
  let min_byte = ref 255 in
  let max_byte = ref 0 in
  let sum = ref 0L in

  for i = 0 to out_count - 1 do
    let val_int =
      if span < 1e-12 then 0
      else
        let scaled = int_of_float (floor ((edges.(i) -. !min_v) *. 255.0 /. span +. 0.5)) in
        clamp_int scaled 0 255
    in
    Bytes.unsafe_set pixels i (Char.chr val_int);
    if val_int < !min_byte then min_byte := val_int;
    if val_int > !max_byte then max_byte := val_int;
    sum := Int64.add !sum (Int64.of_int val_int)
  done;
  (pixels, !min_byte, !max_byte, !sum)
