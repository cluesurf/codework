function multiply_matrices_file(file_path,    line, parts, n_parts, i, tokens, tcount, n, count, idx, a, b, c, r, p, col, row_off, piv_off, factor, tr, total_sum, mid, c00, cmid, clast) {
    tcount = 0
    while ((getline line < file_path) > 0) {
        n_parts = split(line, parts)
        for (i = 1; i <= n_parts; i++) {
            tcount++
            tokens[tcount] = parts[i] + 0
        }
    }
    close(file_path)

    n = int(tokens[1])
    count = n * n
    for (i = 0; i < count; i++) {
        a[i] = tokens[2 + i]
        b[i] = tokens[2 + count + i]
        c[i] = 0.0
    }

    for (r = 0; r < n; r++) {
        row_off = r * n
        for (p = 0; p < n; p++) {
            factor = a[row_off + p]
            piv_off = p * n
            for (col = 0; col < n; col++) {
                c[row_off + col] += factor * b[piv_off + col]
            }
        }
    }

    tr = 0.0
    for (r = 0; r < n; r++) {
        tr += c[r * n + r]
    }
    total_sum = 0.0
    for (i = 0; i < count; i++) {
        total_sum += c[i]
    }
    mid = int(n / 2)
    c00 = c[0]
    cmid = c[mid * n + mid]
    clast = c[count - 1]

    return sprintf("size %d\ntrace %.6f\nsum %.6f\ncorners %.6f %.6f %.6f", n, tr, total_sum, c00, cmid, clast)
}
