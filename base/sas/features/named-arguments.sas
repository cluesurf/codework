%macro connect(host=, port=, tls=);
    %local scheme;
    %if &tls %then %let scheme = https;
    %else %let scheme = http;
    %put &scheme.://&host.:&port;
%mend;

%connect(tls=1, port=443, host=example.com);
