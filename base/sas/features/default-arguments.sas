%macro greet(name, punctuation=!);
    %put Hello, &name.&punctuation;
%mend;

%greet(Ada);
%greet(Ada, punctuation=?);
