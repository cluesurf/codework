%let count = 2;

data _null_;
    array scores{2} (10, 20);
    length key $ 8;
    declare hash meta();
    meta.defineKey('key');
    meta.defineData('active');
    meta.defineDone();
    meta.add(key: 'active', data: 1);
    total = &count + dim(scores);
    put total=;
run;
