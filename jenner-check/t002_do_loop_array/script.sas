/* Adapted from 020.sas / 021.sas (data-mining-with-SAS) - DO LOOP compound
   interest example plus an ARRAY-based Fahrenheit-to-Celsius conversion.
   Both blocks are self-contained in the original notes with inline data;
   unchanged except for isolating them from the surrounding lecture material. */

*** Example: What's the total value of $1000
	after one year investment with API 7.5%,
	and the interest will be cumulated monthly?;
data total;
	Principle = 1000;
	Rate = 0.075/12;
	do Month = 1 to 12;
		Earned + (Principle + Earned) * Rate;
		output;
	end;
run;

proc print data=total;
run;

*** Nesting Loop;
*** Example: What's the total value
	after three years investment with API 7.5%,
	and the interest will be cumulated monthly,
	and invest $1000 at the beginning of each year?;
data nest;
	do year = 1 to 3;
		invest + 1000;
		do month = 1 to 12;
			Interest = invest*(0.075/12);
			Invest + Interest;
			output;
		end;
	end;
run;

proc print data=nest;
run;

/********************* ARRAY ***************************/
*** Example: you want to convert the weekday temperature
	from Fahrenheit to Celsius;
data temp;
	input mon tue wed thr fri sat sun;
cards;
72 68 83 67 71 77 90
;
run;

data temp_2;
	set temp;
	array wkday(*) mon tue wed thr fri sat sun;
	do i = 1 to dim(wkday);
		wkday(i) = (wkday(i)-32)*5/9;
	end;
run;

proc print data=temp_2;
run;
