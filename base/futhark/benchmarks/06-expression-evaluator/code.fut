-- Status codes:
-- 0 = ok, 1 = syntax_error, 2 = unbound_variable, 3 = unknown_function, 4 = arity_mismatch, 5 = division_by_zero

def is_ws (b: u8) : bool =
  b == ' ' || b == '\t' || b == '\n' || b == '\r'

def is_alpha (b: u8) : bool =
  (b >= 'A' && b <= 'Z') || (b >= 'a' && b <= 'z')

def is_digit (b: u8) : bool =
  b >= '0' && b <= '9'

def is_ident [n] (src: [n]u8) (start: i64) (len: i64) : bool =
  if len <= 0
  then false
  else
    let first = src[start]
    let ok0 = is_alpha first || first == '_'
    in ok0 && loop ok = true for i < len do
      let c = src[start + i]
      in ok && (is_alpha c || is_digit c || c == '_')

def parse_number [n] (src: [n]u8) (start: i64) (len: i64) : (bool, f64) =
  if len <= 0
  then (false, 0.0)
  else
    let (neg, pos0) = if src[start] == '-' then (true, 1i64) else (false, 0i64)
    in if pos0 >= len
       then (false, 0.0)
       else
         let (ok, seen_dot, int_part, frac_part, frac_scale, has_int, has_frac) =
           loop (ok, dot, ip, fp, fs, hi, hf) = (true, false, 0.0, 0.0, 1.0, false, false) for k < len - pos0 do
             let c = src[start + pos0 + k]
             in if !ok then (false, dot, ip, fp, fs, hi, hf)
                else if c == '.' then
                  if dot || !hi then (false, true, ip, fp, fs, hi, hf)
                  else (true, true, ip, fp, fs, hi, hf)
                else if is_digit c then
                  let d = f64.i64 (i64.u8 (c - '0'))
                  in if dot
                     then (true, true, ip, fp * 10.0 + d, fs * 10.0, hi, true)
                     else (true, false, ip * 10.0 + d, fp, fs, true, hf)
                else (false, dot, ip, fp, fs, hi, hf)
         in if ok && has_int && (!seen_dot || has_frac)
            then
              let v = int_part + frac_part / frac_scale
              in (true, if neg then -v else v)
            else (false, 0.0)

def tok_eq [n] (src: [n]u8) (s1: i64) (l1: i64) (lit: []u8) : bool =
  let l2 = length lit
  in if l1 != l2
     then false
     else loop eq = true for i < l1 do eq && (src[s1 + i] == lit[i])

def span_eq [n] (src: [n]u8) (s1: i64) (l1: i64) (s2: i64) (l2: i64) : bool =
  if l1 != l2
  then false
  else loop eq = true for i < l1 do eq && (src[s1 + i] == src[s2 + i])

def is_finite (x: f64) : bool =
  x == x && (x - x) == 0.0

-- Node kinds: 0=num, 1=var, 2=neg, 3=bin, 4=let, 5=call
-- Bin ops: 0=+, 1=-, 2=*, 3=/
-- Builtins: 0=abs, 1=min, 2=max, 3=pow, 4=clamp
def evaluate_expression [n] (src: [n]u8) : (i64, f64) =
  if n == 0
  then (1i64, 0.0)
  else
    let (tok_s, tok_l, ntoks, _, cur_s, in_tok) =
      loop (ts, tl, nt, i, cs, it) = (replicate n 0i64, replicate n 0i64, 0i64, 0i64, 0i64, false) while i < n do
        let c = src[i]
        in if is_ws c then
             if it
             then (ts with [nt] = cs, tl with [nt] = i - cs, nt + 1, i + 1, 0i64, false)
             else (ts, tl, nt, i + 1, 0i64, false)
           else if c == '(' || c == ')' then
             let (ts1, tl1, nt1) =
               if it
               then (ts with [nt] = cs, tl with [nt] = i - cs, nt + 1)
               else (ts, tl, nt)
             in (ts1 with [nt1] = i, tl1 with [nt1] = 1, nt1 + 1, i + 1, 0i64, false)
           else
             if it
             then (ts, tl, nt, i + 1, cs, true)
             else (ts, tl, nt, i + 1, i, true)
    let (tok_s, tok_l, ntoks) =
      if in_tok
      then (tok_s with [ntoks] = cur_s, tok_l with [ntoks] = n - cur_s, ntoks + 1)
      else (tok_s, tok_l, ntoks)
    in if ntoks == 0
       then (1i64, 0.0)
       else
         -- Parse into flat AST nodes with an explicit parser stack.
         let max_nodes = ntoks + 4
         let n_kind = replicate max_nodes 0i64
         let n_op = replicate max_nodes 0i64
         let n_num = replicate max_nodes 0.0
         let n_ts = replicate max_nodes 0i64
         let n_tl = replicate max_nodes 0i64
         let n_c0 = replicate max_nodes (-1i64)
         let n_c1 = replicate max_nodes (-1i64)
         let n_c2 = replicate max_nodes (-1i64)
         -- Frame stack for open lists: (frame_kind, head_tok_idx, arg_count, node_idx)
         -- frame_kind: 0=root, 1=neg, 2=bin, 3=let_val, 4=let_body, 5=call
         let st_fk = replicate max_nodes 0i64
         let st_ni = replicate max_nodes 0i64
         let st_ac = replicate max_nodes 0i64
         let (parse_err, pos, next_node, sp, root_idx, n_kind, n_op, n_num, n_ts, n_tl, n_c0, n_c1, n_c2, _, _, _) =
           loop (err, pos, nn, sp, root, nk, no, nu, nts, ntl, nc0, nc1, nc2, sfk, sni, sac) =
                (0i64, 0i64, 0i64, 1i64, -1i64, n_kind, n_op, n_num, n_ts, n_tl, n_c0, n_c1, n_c2, st_fk with [0] = 0, st_ni with [0] = -1, st_ac with [0] = 0)
           while err == 0 && pos < ntoks do
             let ts = tok_s[pos]
             let tl = tok_l[pos]
             in if tok_eq src ts tl "(" then
                  if pos + 1 >= ntoks || tok_eq src tok_s[pos + 1] tok_l[pos + 1] ")"
                  then (1i64, pos, nn, sp, root, nk, no, nu, nts, ntl, nc0, nc1, nc2, sfk, sni, sac)
                  else
                    let hs = tok_s[pos + 1]
                    let hl = tok_l[pos + 1]
                    in if tok_eq src hs hl "let" then
                         if pos + 2 >= ntoks || !is_ident src tok_s[pos + 2] tok_l[pos + 2]
                         then (1i64, pos, nn, sp, root, nk, no, nu, nts, ntl, nc0, nc1, nc2, sfk, sni, sac)
                         else
                           let idx = nn
                           let nk = nk with [idx] = 4
                           let nts = nts with [idx] = tok_s[pos + 2]
                           let ntl = ntl with [idx] = tok_l[pos + 2]
                           in (0i64, pos + 3, nn + 1, sp + 1, root, nk, no, nu, nts, ntl, nc0, nc1, nc2, sfk with [sp] = 3, sni with [sp] = idx, sac with [sp] = 0)
                       else if tok_eq src hs hl "call" then
                         if pos + 2 >= ntoks || !is_ident src tok_s[pos + 2] tok_l[pos + 2]
                         then (1i64, pos, nn, sp, root, nk, no, nu, nts, ntl, nc0, nc1, nc2, sfk, sni, sac)
                         else
                           let idx = nn
                           let nk = nk with [idx] = 5
                           let nts = nts with [idx] = tok_s[pos + 2]
                           let ntl = ntl with [idx] = tok_l[pos + 2]
                           in (0i64, pos + 3, nn + 1, sp + 1, root, nk, no, nu, nts, ntl, nc0, nc1, nc2, sfk with [sp] = 5, sni with [sp] = idx, sac with [sp] = 0)
                       else if tok_eq src hs hl "neg" then
                         let idx = nn
                         let nk = nk with [idx] = 2
                         in (0i64, pos + 2, nn + 1, sp + 1, root, nk, no, nu, nts, ntl, nc0, nc1, nc2, sfk with [sp] = 1, sni with [sp] = idx, sac with [sp] = 0)
                       else if tok_eq src hs hl "+" || tok_eq src hs hl "-" || tok_eq src hs hl "*" || tok_eq src hs hl "/" then
                         let op = if tok_eq src hs hl "+" then 0 else if tok_eq src hs hl "-" then 1 else if tok_eq src hs hl "*" then 2 else 3
                         let idx = nn
                         let nk = nk with [idx] = 3
                         let no = no with [idx] = op
                         in (0i64, pos + 2, nn + 1, sp + 1, root, nk, no, nu, nts, ntl, nc0, nc1, nc2, sfk with [sp] = 2, sni with [sp] = idx, sac with [sp] = 0)
                       else (1i64, pos, nn, sp, root, nk, no, nu, nts, ntl, nc0, nc1, nc2, sfk, sni, sac)
                else if tok_eq src ts tl ")" then
                  if sp <= 1
                  then (1i64, pos, nn, sp, root, nk, no, nu, nts, ntl, nc0, nc1, nc2, sfk, sni, sac)
                  else
                    let top_fk = sfk[sp - 1]
                    let top_ni = sni[sp - 1]
                    let top_ac = sac[sp - 1]
                    let ok_close =
                      if top_fk == 1 then top_ac == 1
                      else if top_fk == 2 then top_ac == 2
                      else if top_fk == 3 || top_fk == 4 then top_ac == 2
                      else true
                    let err_close =
                      if !ok_close
                      then (if top_fk == 1 || top_fk == 2 then 4i64 else 1i64)
                      else 0i64
                    in if err_close != 0
                       then (err_close, pos, nn, sp, root, nk, no, nu, nts, ntl, nc0, nc1, nc2, sfk, sni, sac)
                       else
                         let no = if top_fk == 5 then no with [top_ni] = top_ac else no
                         let sp' = sp - 1
                         let p_fk = sfk[sp' - 1]
                         let p_ni = sni[sp' - 1]
                         let p_ac = sac[sp' - 1]
                         in if p_fk == 0 then
                              if p_ac > 0
                              then (1i64, pos, nn, sp', root, nk, no, nu, nts, ntl, nc0, nc1, nc2, sfk, sni, sac)
                              else (0i64, pos + 1, nn, sp', top_ni, nk, no, nu, nts, ntl, nc0, nc1, nc2, sfk, sni, sac with [sp' - 1] = 1)
                            else
                              let (nc0, nc1, nc2) =
                                if p_ac == 0 then (nc0 with [p_ni] = top_ni, nc1, nc2)
                                else if p_ac == 1 then (nc0, nc1 with [p_ni] = top_ni, nc2)
                                else (nc0, nc1, nc2 with [p_ni] = top_ni)
                              in (0i64, pos + 1, nn, sp', root, nk, no, nu, nts, ntl, nc0, nc1, nc2, sfk, sni, sac with [sp' - 1] = p_ac + 1)
                else
                  let (is_num, val) = parse_number src ts tl
                  let (leaf_err, idx, nk, nu, nts, ntl) =
                    if is_num
                    then (0i64, nn, nk with [nn] = 0, nu with [nn] = val, nts, ntl)
                    else if is_ident src ts tl
                    then (0i64, nn, nk with [nn] = 1, nu, nts with [nn] = ts, ntl with [nn] = tl)
                    else (1i64, nn, nk, nu, nts, ntl)
                  in if leaf_err != 0
                     then (leaf_err, pos, nn, sp, root, nk, no, nu, nts, ntl, nc0, nc1, nc2, sfk, sni, sac)
                     else
                       let p_fk = sfk[sp - 1]
                       let p_ni = sni[sp - 1]
                       let p_ac = sac[sp - 1]
                       in if p_fk == 0 then
                            if p_ac > 0
                            then (1i64, pos, nn + 1, sp, root, nk, no, nu, nts, ntl, nc0, nc1, nc2, sfk, sni, sac)
                            else (0i64, pos + 1, nn + 1, sp, idx, nk, no, nu, nts, ntl, nc0, nc1, nc2, sfk, sni, sac with [sp - 1] = 1)
                          else
                            let (nc0, nc1, nc2) =
                              if p_ac == 0 then (nc0 with [p_ni] = idx, nc1, nc2)
                              else if p_ac == 1 then (nc0, nc1 with [p_ni] = idx, nc2)
                              else (nc0, nc1, nc2 with [p_ni] = idx)
                            in (0i64, pos + 1, nn + 1, sp, root, nk, no, nu, nts, ntl, nc0, nc1, nc2, sfk, sni, sac with [sp - 1] = p_ac + 1)
         in if parse_err != 0
            then (parse_err, 0.0)
            else if sp != 1 || root_idx < 0 || pos != ntoks
            then (1i64, 0.0)
            else
              -- Iterative evaluation stack: (node_idx, phase)
              let cap = max_nodes * 4
              let ev_ni = replicate cap 0i64
              let ev_ph = replicate cap 0i64
              let val_st = replicate cap 0.0
              let env_s = replicate cap 0i64
              let env_l = replicate cap 0i64
              let env_v = replicate cap 0.0
              let (eval_err, _, vsp, _, _, _, val_st, _, _, _) =
                loop (err, esp, vsp, env_top, ev_ni, ev_ph, val_st, env_s, env_l, env_v) =
                     (0i64, 1i64, 0i64, 0i64, ev_ni with [0] = root_idx, ev_ph with [0] = 0, val_st, env_s, env_l, env_v)
                while err == 0 && esp > 0 do
                  let esp' = esp - 1
                  let ni = ev_ni[esp']
                  let ph = ev_ph[esp']
                  let kind = n_kind[ni]
                  in if kind == 0 then
                       (0i64, esp', vsp + 1, env_top, ev_ni, ev_ph, val_st with [vsp] = n_num[ni], env_s, env_l, env_v)
                     else if kind == 1 then
                       let vs = n_ts[ni]
                       let vl = n_tl[ni]
                       let (found, found_v, _) =
                         loop (fnd, fv, k) = (false, 0.0, env_top - 1) while !fnd && k >= 0 do
                           if span_eq src vs vl env_s[k] env_l[k]
                           then (true, env_v[k], k - 1)
                           else (false, 0.0, k - 1)
                       in if found
                          then (0i64, esp', vsp + 1, env_top, ev_ni, ev_ph, val_st with [vsp] = found_v, env_s, env_l, env_v)
                          else (2i64, esp', vsp, env_top, ev_ni, ev_ph, val_st, env_s, env_l, env_v)
                     else if kind == 2 then
                       if ph == 0
                       then
                         let ev_ni = (ev_ni with [esp'] = ni) with [esp' + 1] = n_c0[ni]
                         let ev_ph = (ev_ph with [esp'] = 1) with [esp' + 1] = 0
                         in (0i64, esp' + 2, vsp, env_top, ev_ni, ev_ph, val_st, env_s, env_l, env_v)
                       else
                         let v = -val_st[vsp - 1]
                         in if is_finite v
                            then (0i64, esp', vsp, env_top, ev_ni, ev_ph, val_st with [vsp - 1] = v, env_s, env_l, env_v)
                            else (5i64, esp', vsp, env_top, ev_ni, ev_ph, val_st, env_s, env_l, env_v)
                     else if kind == 3 then
                       if ph == 0
                       then
                         let ev_ni = ((ev_ni with [esp'] = ni) with [esp' + 1] = n_c1[ni]) with [esp' + 2] = n_c0[ni]
                         let ev_ph = ((ev_ph with [esp'] = 1) with [esp' + 1] = 0) with [esp' + 2] = 0
                         in (0i64, esp' + 3, vsp, env_top, ev_ni, ev_ph, val_st, env_s, env_l, env_v)
                       else
                         let r = val_st[vsp - 1]
                         let l = val_st[vsp - 2]
                         let op = n_op[ni]
                         in if op == 3 && r == 0.0
                            then (5i64, esp', vsp, env_top, ev_ni, ev_ph, val_st, env_s, env_l, env_v)
                            else
                              let out =
                                if op == 0 then l + r
                                else if op == 1 then l - r
                                else if op == 2 then l * r
                                else l / r
                              in if is_finite out
                                 then (0i64, esp', vsp - 1, env_top, ev_ni, ev_ph, val_st with [vsp - 2] = out, env_s, env_l, env_v)
                                 else (5i64, esp', vsp, env_top, ev_ni, ev_ph, val_st, env_s, env_l, env_v)
                     else if kind == 4 then
                       if ph == 0
                       then
                         let ev_ni = (ev_ni with [esp'] = ni) with [esp' + 1] = n_c0[ni]
                         let ev_ph = (ev_ph with [esp'] = 1) with [esp' + 1] = 0
                         in (0i64, esp' + 2, vsp, env_top, ev_ni, ev_ph, val_st, env_s, env_l, env_v)
                       else if ph == 1
                       then
                         let v = val_st[vsp - 1]
                         let env_s = env_s with [env_top] = n_ts[ni]
                         let env_l = env_l with [env_top] = n_tl[ni]
                         let env_v = env_v with [env_top] = v
                         let ev_ni = (ev_ni with [esp'] = ni) with [esp' + 1] = n_c1[ni]
                         let ev_ph = (ev_ph with [esp'] = 2) with [esp' + 1] = 0
                         in (0i64, esp' + 2, vsp - 1, env_top + 1, ev_ni, ev_ph, val_st, env_s, env_l, env_v)
                       else
                         (0i64, esp', vsp, env_top - 1, ev_ni, ev_ph, val_st, env_s, env_l, env_v)
                     else
                       -- Builtin call
                       let fn_s = n_ts[ni]
                       let fn_l = n_tl[ni]
                       let ac = n_op[ni]
                       let expected =
                         if tok_eq src fn_s fn_l "abs" then 1i64
                         else if tok_eq src fn_s fn_l "min" then 2i64
                         else if tok_eq src fn_s fn_l "max" then 2i64
                         else if tok_eq src fn_s fn_l "pow" then 2i64
                         else if tok_eq src fn_s fn_l "clamp" then 3i64
                         else -1i64
                       in if expected < 0
                          then (3i64, esp', vsp, env_top, ev_ni, ev_ph, val_st, env_s, env_l, env_v)
                          else if ac != expected
                          then (4i64, esp', vsp, env_top, ev_ni, ev_ph, val_st, env_s, env_l, env_v)
                          else if ph == 0
                          then
                            let ev_ni = ev_ni with [esp'] = ni
                            let ev_ph = ev_ph with [esp'] = 1
                            let ev_ni =
                              if ac == 1 then ev_ni with [esp' + 1] = n_c0[ni]
                              else if ac == 2 then (ev_ni with [esp' + 1] = n_c1[ni]) with [esp' + 2] = n_c0[ni]
                              else ((ev_ni with [esp' + 1] = n_c2[ni]) with [esp' + 2] = n_c1[ni]) with [esp' + 3] = n_c0[ni]
                            let ev_ph =
                              if ac == 1 then ev_ph with [esp' + 1] = 0
                              else if ac == 2 then (ev_ph with [esp' + 1] = 0) with [esp' + 2] = 0
                              else ((ev_ph with [esp' + 1] = 0) with [esp' + 2] = 0) with [esp' + 3] = 0
                            in (0i64, esp' + 1 + ac, vsp, env_top, ev_ni, ev_ph, val_st, env_s, env_l, env_v)
                          else
                            let out =
                              if tok_eq src fn_s fn_l "abs" then f64.abs val_st[vsp - 1]
                              else if tok_eq src fn_s fn_l "min" then f64.min val_st[vsp - 2] val_st[vsp - 1]
                              else if tok_eq src fn_s fn_l "max" then f64.max val_st[vsp - 2] val_st[vsp - 1]
                              else if tok_eq src fn_s fn_l "pow" then val_st[vsp - 2] ** val_st[vsp - 1]
                              else f64.min (f64.max val_st[vsp - 3] val_st[vsp - 2]) val_st[vsp - 1]
                            let new_vsp = vsp - ac + 1
                            in if is_finite out
                               then (0i64, esp', new_vsp, env_top, ev_ni, ev_ph, val_st with [new_vsp - 1] = out, env_s, env_l, env_v)
                               else (5i64, esp', vsp, env_top, ev_ni, ev_ph, val_st, env_s, env_l, env_v)
              in if eval_err != 0
                 then (eval_err, 0.0)
                 else if vsp != 1
                 then (1i64, 0.0)
                 else
                   let res = val_st[0]
                   let norm = if f64.abs res < 1e-12 then 0.0 else res
                   in (0i64, norm)
