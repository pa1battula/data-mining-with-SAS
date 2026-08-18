/* Adapted from 023.sas (data-mining-with-SAS) - PROC FREQ two-way and
   three-way crosstabs with custom PROC FORMAT bucketing (height/weight
   into named ranges). The original reads dt.diabetes from an external
   libname not present in the repo; substituted with a small synthetic
   inline dataset of the same height/weight/sex shape (fabricated values,
   not real records) so the same PROC FREQ + FORMAT steps run unmodified. */

data diabetes;
	input sex $ height weight;
	datalines;
M 68 165
M 70 190
M 66 150
F 64 130
F 62 120
F 66 145
M 72 210
F 65 140
M 69 175
F 63 125
M 71 200
F 67 155
;
run;

proc freq data=diabetes;
tables height;
run;
proc freq data=diabetes;
tables weight;
run;

* Two-Way Table;
proc freq data=diabetes;
tables height * weight;
run;

proc format;
	value wtfmt low-139="<140"
				140-180="140-180"
				181-high=">180";
	value htfmt low-64="<5'5"
				65-70="5'5-5'10"
				71-high=">5'10";
run;
proc freq data=diabetes;
tables height * weight;
format height htfmt. weight wtfmt.;
run;

proc freq data=diabetes;
tables height * weight / list;
format height htfmt. weight wtfmt.;
run;

*** Three-Way Table;
proc freq data=diabetes;
tables sex*height * weight;
format height htfmt. weight wtfmt.;
run;
proc freq data=diabetes;
tables sex*height * weight
	/ nofreq nopercent norow nocol;
format height htfmt. weight wtfmt.;
run;
