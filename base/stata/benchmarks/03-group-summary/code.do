capture program drop group_summary
program define group_summary
    sort category
    collapse (count) count=value ///
             (mean) mean_value=value ///
             (median) median_value=value ///
             (sd) stddev_value=value, by(category)
end
