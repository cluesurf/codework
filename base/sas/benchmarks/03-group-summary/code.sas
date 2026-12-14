%macro group_summary(input_dataset=work.observations, out_dataset=work.group_stats);
    proc sort data=&input_dataset. out=work._sorted_obs;
        by category;
    run;

    proc means data=work._sorted_obs noprint;
        by category;
        var value;
        output out=&out_dataset.(drop=_type_ _freq_)
            n=count
            mean=mean_value
            median=median_value
            std=stddev_value;
    run;
%mend group_summary;
