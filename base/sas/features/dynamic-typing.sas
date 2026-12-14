%let slot = 10;
%let added = %eval(&slot + 5);
%let slot = ten;
%let size = %length(&slot);
%put added=&added size=&size;
