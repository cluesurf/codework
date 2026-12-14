program image_processing
  use, intrinsic :: iso_fortran_env, only: int8, int32, int64, real64
  implicit none

  character(len=1024) :: input_path, output_path, arg
  character(len=32) :: tokens(4)
  character(len=128) :: header_str
  integer :: argc, ios, u, out_w, out_h, in_w, in_h, max_val
  integer(int64) :: fsize, i, start_i, offset, p, idx, in_pixels, out_pixels, total_sum
  integer :: n_tok, b, dx, dy, x, y, x0, x1, y0, y1, val, min_byte, max_byte
  integer :: xm2, xm1, xp1, xp2, ym2, ym1, yp1, yp2
  integer(int8), allocatable :: raw(:), out_bytes(:)
  real(real64), allocatable :: gray(:), resized(:), horiz(:), blurred(:), edges(:)
  integer, allocatable :: sx_x0(:), sx_x1(:)
  real(real64), allocatable :: sx_fx(:), sx_omfx(:)
  real(real64) :: sx, sy, fx, fy, omfy, r_v, g_v, b_v, inv_256
  real(real64) :: tl, tc, tr, ml, mr, bl, bc, br, gx, gy, mag, min_v, max_v, span, scale, mean_val

  argc = command_argument_count()
  if (argc < 4) then
    write(*, '(A)') 'Usage: program <input_ppm> <output_pgm> <out_width> <out_height> [workers]'
    stop 1
  end if

  call get_command_argument(1, input_path)
  call get_command_argument(2, output_path)
  call get_command_argument(3, arg)
  read(arg, *, iostat=ios) out_w
  if (ios /= 0) stop 1
  call get_command_argument(4, arg)
  read(arg, *, iostat=ios) out_h
  if (ios /= 0) stop 1

  open(newunit=u, file=trim(input_path), access='stream', form='unformatted', status='old', iostat=ios)
  if (ios /= 0) stop 1
  inquire(unit=u, size=fsize)
  allocate(raw(fsize))
  read(u) raw
  close(u)

  i = 1_int64
  n_tok = 0
  do while (n_tok < 4 .and. i <= fsize)
    do while (i <= fsize)
      b = iand(int(raw(i), int32), 255)
      if (b /= 32 .and. b /= 9 .and. b /= 10 .and. b /= 13) exit
      i = i + 1_int64
    end do
    if (i <= fsize .and. iand(int(raw(i), int32), 255) == 35) then
      do while (i <= fsize .and. iand(int(raw(i), int32), 255) /= 10)
        i = i + 1_int64
      end do
      cycle
    end if
    start_i = i
    do while (i <= fsize)
      b = iand(int(raw(i), int32), 255)
      if (b == 32 .or. b == 9 .or. b == 10 .or. b == 13 .or. b == 35) exit
      i = i + 1_int64
    end do
    if (i > start_i) then
      n_tok = n_tok + 1
      tokens(n_tok) = ''
      do p = start_i, i - 1_int64
        tokens(n_tok)(p - start_i + 1 : p - start_i + 1) = achar(iand(int(raw(p), int32), 255))
      end do
    end if
  end do

  if (n_tok < 4 .or. trim(tokens(1)) /= 'P6') stop 1
  read(tokens(2), *) in_w
  read(tokens(3), *) in_h
  read(tokens(4), *) max_val
  if (max_val /= 255) stop 1
  offset = i + 1_int64

  in_pixels = int(in_w, int64) * int(in_h, int64)
  allocate(gray(0:in_pixels - 1))
  p = offset
  do idx = 0_int64, in_pixels - 1_int64
    r_v = real(iand(int(raw(p), int32), 255), real64)
    g_v = real(iand(int(raw(p + 1_int64), int32), 255), real64)
    b_v = real(iand(int(raw(p + 2_int64), int32), 255), real64)
    gray(idx) = 0.299_real64 * r_v + 0.587_real64 * g_v + 0.114_real64 * b_v
    p = p + 3_int64
  end do

  out_pixels = int(out_w, int64) * int(out_h, int64)
  allocate(resized(0:out_pixels - 1), horiz(0:out_pixels - 1), &
           blurred(0:out_pixels - 1), edges(0:out_pixels - 1), out_bytes(out_pixels))
  allocate(sx_x0(0:out_w - 1), sx_x1(0:out_w - 1), sx_fx(0:out_w - 1), sx_omfx(0:out_w - 1))

  do dx = 0, out_w - 1
    if (out_w > 1) then
      sx = real(dx * (in_w - 1), real64) / real(out_w - 1, real64)
    else
      sx = 0.0_real64
    end if
    x0 = int(floor(sx))
    x1 = min(x0 + 1, in_w - 1)
    fx = sx - real(x0, real64)
    sx_x0(dx) = x0
    sx_x1(dx) = x1
    sx_fx(dx) = fx
    sx_omfx(dx) = 1.0_real64 - fx
  end do

  do dy = 0, out_h - 1
    if (out_h > 1) then
      sy = real(dy * (in_h - 1), real64) / real(out_h - 1, real64)
    else
      sy = 0.0_real64
    end if
    y0 = int(floor(sy))
    y1 = min(y0 + 1, in_h - 1)
    fy = sy - real(y0, real64)
    omfy = 1.0_real64 - fy
    do dx = 0, out_w - 1
      resized(int(dy, int64) * out_w + dx) = &
        sx_omfx(dx) * omfy * gray(int(y0, int64) * in_w + sx_x0(dx)) + &
        sx_fx(dx)   * omfy * gray(int(y0, int64) * in_w + sx_x1(dx)) + &
        sx_omfx(dx) * fy   * gray(int(y1, int64) * in_w + sx_x0(dx)) + &
        sx_fx(dx)   * fy   * gray(int(y1, int64) * in_w + sx_x1(dx))
    end do
  end do

  do y = 0, out_h - 1
    do x = 0, out_w - 1
      xm2 = max(0, min(out_w - 1, x - 2))
      xm1 = max(0, min(out_w - 1, x - 1))
      xp1 = max(0, min(out_w - 1, x + 1))
      xp2 = max(0, min(out_w - 1, x + 2))
      horiz(int(y, int64) * out_w + x) = &
        resized(int(y, int64) * out_w + xm2) + &
        4.0_real64 * resized(int(y, int64) * out_w + xm1) + &
        6.0_real64 * resized(int(y, int64) * out_w + x) + &
        4.0_real64 * resized(int(y, int64) * out_w + xp1) + &
        resized(int(y, int64) * out_w + xp2)
    end do
  end do

  inv_256 = 1.0_real64 / 256.0_real64
  do y = 0, out_h - 1
    ym2 = max(0, min(out_h - 1, y - 2))
    ym1 = max(0, min(out_h - 1, y - 1))
    yp1 = max(0, min(out_h - 1, y + 1))
    yp2 = max(0, min(out_h - 1, y + 2))
    do x = 0, out_w - 1
      blurred(int(y, int64) * out_w + x) = ( &
        horiz(int(ym2, int64) * out_w + x) + &
        4.0_real64 * horiz(int(ym1, int64) * out_w + x) + &
        6.0_real64 * horiz(int(y, int64) * out_w + x) + &
        4.0_real64 * horiz(int(yp1, int64) * out_w + x) + &
        horiz(int(yp2, int64) * out_w + x)) * inv_256
    end do
  end do

  min_v = huge(1.0_real64)
  max_v = -huge(1.0_real64)
  do y = 0, out_h - 1
    ym1 = max(0, min(out_h - 1, y - 1))
    yp1 = max(0, min(out_h - 1, y + 1))
    do x = 0, out_w - 1
      xm1 = max(0, min(out_w - 1, x - 1))
      xp1 = max(0, min(out_w - 1, x + 1))
      tl = blurred(int(ym1, int64) * out_w + xm1)
      tc = blurred(int(ym1, int64) * out_w + x)
      tr = blurred(int(ym1, int64) * out_w + xp1)
      ml = blurred(int(y,   int64) * out_w + xm1)
      mr = blurred(int(y,   int64) * out_w + xp1)
      bl = blurred(int(yp1, int64) * out_w + xm1)
      bc = blurred(int(yp1, int64) * out_w + x)
      br = blurred(int(yp1, int64) * out_w + xp1)
      gx = -tl + tr - 2.0_real64 * ml + 2.0_real64 * mr - bl + br
      gy = -tl - 2.0_real64 * tc - tr + bl + 2.0_real64 * bc + br
      mag = hypot(gx, gy)
      edges(int(y, int64) * out_w + x) = mag
      if (mag < min_v) min_v = mag
      if (mag > max_v) max_v = mag
    end do
  end do

  span = max_v - min_v
  min_byte = 255
  max_byte = 0
  total_sum = 0_int64

  if (span < 1.0e-12_real64) then
    out_bytes = 0_int8
    min_byte = 0
    max_byte = 0
  else
    scale = 255.0_real64 / span
    do idx = 0_int64, out_pixels - 1_int64
      val = int(floor((edges(idx) - min_v) * scale + 0.5_real64))
      if (val < 0) val = 0
      if (val > 255) val = 255
      if (val > 127) then
        out_bytes(idx + 1_int64) = int(val - 256, int8)
      else
        out_bytes(idx + 1_int64) = int(val, int8)
      end if
      if (val < min_byte) min_byte = val
      if (val > max_byte) max_byte = val
      total_sum = total_sum + int(val, int64)
    end do
  end if

  write(header_str, '(A, A, I0, 1X, I0, A, A, A)') 'P5', achar(10), out_w, out_h, achar(10), '255', achar(10)
  open(newunit=u, file=trim(output_path), access='stream', form='unformatted', status='replace', iostat=ios)
  if (ios /= 0) stop 1
  write(u) trim(header_str)
  write(u) out_bytes
  close(u)

  mean_val = real(total_sum, real64) / real(out_pixels, real64)
  write(*, '(A, I0, A, I0, A, I0, A, I0, A, A, A, I0)') &
    'dimensions ', out_w, 'x', out_h, ' min ', min_byte, ' max ', max_byte, &
    ' mean ', trim(format_f4(mean_val)), ' sum ', total_sum

contains

  function format_f4(val) result(res)
    real(real64), intent(in) :: val
    character(len=64) :: res, tmp
    write(tmp, '(F0.4)') val
    tmp = adjustl(tmp)
    if (tmp(1:1) == '.') then
      res = '0' // trim(tmp)
    else if (tmp(1:2) == '-.') then
      res = '-0' // trim(tmp(2:))
    else
      res = trim(tmp)
    end if
  end function format_f4

end program image_processing
