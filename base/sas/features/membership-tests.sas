data _null_;
    do role = 'admin', 'guest';
        allowed = (role in ('admin', 'editor', 'viewer'));
        put role= allowed=;
    end;
run;
