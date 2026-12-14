FUNCTION group_summary, categories, values
  COMPILE_OPT idl2
  order = SORT(categories)
  sorted_categories = categories[order]
  unique_indices = UNIQ(sorted_categories)
  group_count = N_ELEMENTS(unique_indices)

  row_template = { category: '', count: 0L, mean: 0.0D, median: 0.0D, stddev: 0.0D }
  results = REPLICATE(row_template, group_count)

  FOR g = 0L, group_count - 1L DO BEGIN
    label = sorted_categories[unique_indices[g]]
    matches = WHERE(categories EQ label, n)
    subset = DOUBLE(values[matches])
    results[g].category = label
    results[g].count = n
    results[g].mean = MEAN(subset, /DOUBLE)
    results[g].median = MEDIAN(subset, /DOUBLE, /EVEN)
    results[g].stddev = (n LE 1L) ? 0.0D : STDDEV(subset, /DOUBLE)
  ENDFOR

  RETURN, results
END
