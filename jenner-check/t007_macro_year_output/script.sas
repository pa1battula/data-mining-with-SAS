/* Adapted from 034.sas (data-mining-with-SAS) - a parameterized macro
   (%year_output) that builds a base "year" dataset and then uses a %do
   loop to generate one subset dataset per year up to the macro argument.
   Fully self-contained in the original with no external dependency;
   unchanged except for isolating this block and adding a PROC PRINT of
   one generated dataset so the run produces visible output. */

%macro year_output(end_year);
data year;
	do year = 1900 to &end_year;
	output;
	end;
run;
%do i = 1900 %to &end_year;
	data year_&i.;
		set year;
		if year = &i.;
	run;
%end;
%mend;

%year_output(1905);

proc print data=year;
run;

proc print data=year_1903;
run;
