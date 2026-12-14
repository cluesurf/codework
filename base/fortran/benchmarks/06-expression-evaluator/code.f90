module code_module
  use, intrinsic :: iso_fortran_env, only: real64
  use, intrinsic :: ieee_arithmetic, only: ieee_is_finite
  implicit none

  integer, parameter :: MAX_TOKENS = 4096
  integer, parameter :: MAX_NODES  = 4096
  integer, parameter :: MAX_ARGS   = 64
  integer, parameter :: MAX_ENV    = 512

  integer, parameter :: NK_NUM  = 1
  integer, parameter :: NK_VAR  = 2
  integer, parameter :: NK_NEG  = 3
  integer, parameter :: NK_BIN  = 4
  integer, parameter :: NK_LET  = 5
  integer, parameter :: NK_CALL = 6

  type :: ast_node
    integer :: kind = 0
    real(real64) :: num_val = 0.0_real64
    character(len=64) :: name = ''
    character(len=1) :: op = ' '
    integer :: left = 0
    integer :: right = 0
    integer :: arg_count = 0
    integer :: args(MAX_ARGS) = 0
  end type ast_node

  character(len=64) :: tokens(MAX_TOKENS)
  integer :: tok_count = 0
  integer :: tok_pos = 1
  type(ast_node) :: nodes(MAX_NODES)
  integer :: node_count = 0
  character(len=64) :: env_names(MAX_ENV)
  real(real64) :: env_vals(MAX_ENV)
  integer :: env_top = 0
  character(len=32) :: err_code = ''

contains

  subroutine evaluate_line(line, result_val, out_err)
    character(len=*), intent(in) :: line
    real(real64), intent(out) :: result_val
    character(len=32), intent(out) :: out_err
    integer :: root_idx

    err_code = ''
    node_count = 0
    env_top = 0
    result_val = 0.0_real64

    call tokenize(line)
    tok_pos = 1

    if (len_trim(err_code) == 0) then
      root_idx = parse_expr()
    end if
    if (len_trim(err_code) == 0 .and. tok_pos <= tok_count) then
      err_code = 'syntax_error'
    end if

    if (len_trim(err_code) == 0) then
      result_val = eval_node(root_idx)
    end if

    out_err = err_code
  end subroutine evaluate_line

  logical function is_space(ch)
    character(len=1), intent(in) :: ch
    integer :: c
    c = iachar(ch)
    is_space = (c == 32 .or. c == 9 .or. c == 10 .or. c == 13)
  end function is_space

  subroutine tokenize(line)
    character(len=*), intent(in) :: line
    integer :: i, j, n
    character(len=1) :: ch
    tok_count = 0
    n = len(line)
    i = 1
    do while (i <= n)
      ch = line(i:i)
      if (is_space(ch)) then
        i = i + 1
        cycle
      end if
      if (ch == '(' .or. ch == ')') then
        if (tok_count >= MAX_TOKENS) then
          err_code = 'syntax_error'
          return
        end if
        tok_count = tok_count + 1
        tokens(tok_count) = ch
        i = i + 1
        cycle
      end if
      j = i
      do while (j <= n)
        if (is_space(line(j:j)) .or. line(j:j) == '(' .or. line(j:j) == ')') exit
        j = j + 1
      end do
      if (tok_count >= MAX_TOKENS .or. j - i > len(tokens(1))) then
        err_code = 'syntax_error'
        return
      end if
      tok_count = tok_count + 1
      tokens(tok_count) = line(i:j - 1)
      i = j
    end do
  end subroutine tokenize

  logical function is_ident(tok)
    character(len=*), intent(in) :: tok
    integer :: k, n, c
    n = len_trim(tok)
    if (n == 0) then
      is_ident = .false.
      return
    end if
    c = iachar(tok(1:1))
    if (.not. ((c >= 65 .and. c <= 90) .or. (c >= 97 .and. c <= 122) .or. c == 95)) then
      is_ident = .false.
      return
    end if
    do k = 2, n
      c = iachar(tok(k:k))
      if (.not. ((c >= 65 .and. c <= 90) .or. (c >= 97 .and. c <= 122) .or. &
                 (c >= 48 .and. c <= 57) .or. c == 95)) then
        is_ident = .false.
        return
      end if
    end do
    is_ident = .true.
  end function is_ident

  logical function is_number(tok)
    character(len=*), intent(in) :: tok
    integer :: k, n, start_idx, c
    logical :: has_dot, has_digit_before, has_digit_after
    n = len_trim(tok)
    if (n == 0) then
      is_number = .false.
      return
    end if
    start_idx = 1
    if (tok(1:1) == '-') then
      if (n == 1) then
        is_number = .false.
        return
      end if
      start_idx = 2
    end if
    has_dot = .false.
    has_digit_before = .false.
    has_digit_after = .false.
    do k = start_idx, n
      c = iachar(tok(k:k))
      if (c >= 48 .and. c <= 57) then
        if (has_dot) then
          has_digit_after = .true.
        else
          has_digit_before = .true.
        end if
      else if (tok(k:k) == '.') then
        if (has_dot) then
          is_number = .false.
          return
        end if
        has_dot = .true.
      else
        is_number = .false.
        return
      end if
    end do
    if (.not. has_digit_before) then
      is_number = .false.
      return
    end if
    if (has_dot .and. .not. has_digit_after) then
      is_number = .false.
      return
    end if
    is_number = .true.
  end function is_number

  integer function alloc_node(kind)
    integer, intent(in) :: kind
    if (node_count >= MAX_NODES) then
      err_code = 'syntax_error'
      alloc_node = 0
      return
    end if
    node_count = node_count + 1
    nodes(node_count)%kind = kind
    nodes(node_count)%num_val = 0.0_real64
    nodes(node_count)%name = ''
    nodes(node_count)%op = ' '
    nodes(node_count)%left = 0
    nodes(node_count)%right = 0
    nodes(node_count)%arg_count = 0
    alloc_node = node_count
  end function alloc_node

  recursive function parse_expr() result(idx)
    integer :: idx, r_ios, val_node, body_node, argc_local, a_idx
    integer :: local_args(MAX_ARGS)
    character(len=64) :: tok, head, name_tok
    real(real64) :: v

    idx = 0
    if (len_trim(err_code) > 0) return
    if (tok_pos > tok_count) then
      err_code = 'syntax_error'
      return
    end if

    tok = tokens(tok_pos)
    tok_pos = tok_pos + 1

    if (trim(tok) == ')') then
      err_code = 'syntax_error'
      return
    end if

    if (trim(tok) /= '(') then
      if (is_number(tok)) then
        read(tok, *, iostat=r_ios) v
        if (r_ios /= 0) then
          err_code = 'syntax_error'
          return
        end if
        idx = alloc_node(NK_NUM)
        if (idx == 0) return
        nodes(idx)%num_val = v
        return
      else if (is_ident(tok)) then
        idx = alloc_node(NK_VAR)
        if (idx == 0) return
        nodes(idx)%name = tok
        return
      else
        err_code = 'syntax_error'
        return
      end if
    end if

    if (tok_pos > tok_count) then
      err_code = 'syntax_error'
      return
    end if
    if (trim(tokens(tok_pos)) == ')') then
      err_code = 'syntax_error'
      return
    end if

    head = tokens(tok_pos)
    tok_pos = tok_pos + 1

    if (trim(head) == 'let') then
      if (tok_pos > tok_count) then
        err_code = 'syntax_error'
        return
      end if
      name_tok = tokens(tok_pos)
      tok_pos = tok_pos + 1
      if (.not. is_ident(name_tok)) then
        err_code = 'syntax_error'
        return
      end if
      val_node = parse_expr()
      if (len_trim(err_code) > 0) return
      body_node = parse_expr()
      if (len_trim(err_code) > 0) return
      if (tok_pos > tok_count) then
        err_code = 'syntax_error'
        return
      end if
      if (trim(tokens(tok_pos)) /= ')') then
        err_code = 'syntax_error'
        return
      end if
      tok_pos = tok_pos + 1
      idx = alloc_node(NK_LET)
      if (idx == 0) return
      nodes(idx)%name = name_tok
      nodes(idx)%left = val_node
      nodes(idx)%right = body_node
      return
    end if

    if (trim(head) == 'call') then
      if (tok_pos > tok_count) then
        err_code = 'syntax_error'
        return
      end if
      name_tok = tokens(tok_pos)
      tok_pos = tok_pos + 1
      if (.not. is_ident(name_tok)) then
        err_code = 'syntax_error'
        return
      end if
      argc_local = 0
      do
        if (tok_pos > tok_count) exit
        if (trim(tokens(tok_pos)) == ')') exit
        a_idx = parse_expr()
        if (len_trim(err_code) > 0) return
        if (argc_local >= MAX_ARGS) then
          err_code = 'syntax_error'
          return
        end if
        argc_local = argc_local + 1
        local_args(argc_local) = a_idx
      end do
      if (tok_pos > tok_count) then
        err_code = 'syntax_error'
        return
      end if
      if (trim(tokens(tok_pos)) /= ')') then
        err_code = 'syntax_error'
        return
      end if
      tok_pos = tok_pos + 1
      idx = alloc_node(NK_CALL)
      if (idx == 0) return
      nodes(idx)%name = name_tok
      nodes(idx)%arg_count = argc_local
      if (argc_local > 0) nodes(idx)%args(1:argc_local) = local_args(1:argc_local)
      return
    end if

    if (trim(head) == 'neg' .or. trim(head) == '+' .or. trim(head) == '-' .or. &
        trim(head) == '*' .or. trim(head) == '/') then
      argc_local = 0
      do
        if (tok_pos > tok_count) exit
        if (trim(tokens(tok_pos)) == ')') exit
        a_idx = parse_expr()
        if (len_trim(err_code) > 0) return
        if (argc_local >= MAX_ARGS) then
          err_code = 'syntax_error'
          return
        end if
        argc_local = argc_local + 1
        local_args(argc_local) = a_idx
      end do
      if (tok_pos > tok_count) then
        err_code = 'syntax_error'
        return
      end if
      if (trim(tokens(tok_pos)) /= ')') then
        err_code = 'syntax_error'
        return
      end if
      tok_pos = tok_pos + 1
      if (trim(head) == 'neg') then
        if (argc_local /= 1) then
          err_code = 'arity_mismatch'
          return
        end if
        idx = alloc_node(NK_NEG)
        if (idx == 0) return
        nodes(idx)%left = local_args(1)
        return
      else
        if (argc_local /= 2) then
          err_code = 'arity_mismatch'
          return
        end if
        idx = alloc_node(NK_BIN)
        if (idx == 0) return
        nodes(idx)%op = head(1:1)
        nodes(idx)%left = local_args(1)
        nodes(idx)%right = local_args(2)
        return
      end if
    end if

    err_code = 'syntax_error'
  end function parse_expr

  recursive function eval_node(idx) result(val)
    integer, intent(in) :: idx
    real(real64) :: val, l, r, v0, v1, v2
    integer :: k, expected_arity
    logical :: found
    character(len=64) :: fname

    val = 0.0_real64
    if (len_trim(err_code) > 0) return
    if (idx <= 0 .or. idx > node_count) then
      err_code = 'syntax_error'
      return
    end if

    select case (nodes(idx)%kind)
    case (NK_NUM)
      val = nodes(idx)%num_val

    case (NK_VAR)
      found = .false.
      do k = env_top, 1, -1
        if (trim(env_names(k)) == trim(nodes(idx)%name)) then
          val = env_vals(k)
          found = .true.
          exit
        end if
      end do
      if (.not. found) err_code = 'unbound_variable'

    case (NK_NEG)
      val = -eval_node(nodes(idx)%left)

    case (NK_BIN)
      l = eval_node(nodes(idx)%left)
      if (len_trim(err_code) > 0) return
      r = eval_node(nodes(idx)%right)
      if (len_trim(err_code) > 0) return
      select case (nodes(idx)%op)
      case ('+')
        val = l + r
      case ('-')
        val = l - r
      case ('*')
        val = l * r
      case ('/')
        if (r == 0.0_real64) then
          err_code = 'division_by_zero'
          return
        end if
        val = l / r
      end select
      if (.not. ieee_is_finite(val)) err_code = 'division_by_zero'

    case (NK_LET)
      v0 = eval_node(nodes(idx)%left)
      if (len_trim(err_code) > 0) return
      if (env_top >= MAX_ENV) then
        err_code = 'syntax_error'
        return
      end if
      env_top = env_top + 1
      env_names(env_top) = nodes(idx)%name
      env_vals(env_top) = v0
      val = eval_node(nodes(idx)%right)
      env_top = env_top - 1

    case (NK_CALL)
      fname = trim(nodes(idx)%name)
      select case (trim(fname))
      case ('abs')
        expected_arity = 1
      case ('min', 'max', 'pow')
        expected_arity = 2
      case ('clamp')
        expected_arity = 3
      case default
        err_code = 'unknown_function'
        return
      end select

      if (nodes(idx)%arg_count /= expected_arity) then
        err_code = 'arity_mismatch'
        return
      end if

      v0 = eval_node(nodes(idx)%args(1))
      if (len_trim(err_code) > 0) return
      if (expected_arity >= 2) then
        v1 = eval_node(nodes(idx)%args(2))
        if (len_trim(err_code) > 0) return
      end if
      if (expected_arity >= 3) then
        v2 = eval_node(nodes(idx)%args(3))
        if (len_trim(err_code) > 0) return
      end if

      select case (trim(fname))
      case ('abs')
        val = abs(v0)
      case ('min')
        val = min(v0, v1)
      case ('max')
        val = max(v0, v1)
      case ('pow')
        if (v0 < 0.0_real64 .and. v1 /= real(nint(v1), real64)) then
          err_code = 'division_by_zero'
          return
        end if
        if (v0 == 0.0_real64 .and. v1 < 0.0_real64) then
          err_code = 'division_by_zero'
          return
        end if
        val = v0 ** v1
      case ('clamp')
        val = min(max(v0, v1), v2)
      end select

      if (.not. ieee_is_finite(val)) err_code = 'division_by_zero'
    end select
  end function eval_node

end module code_module
