/* Adapted from 029.sas (data-mining-with-SAS) - simple linear regression
   (PROC REG) of optical absorbance on log(DNase concentration). The
   original reads a fixed external file (Assay.txt) that isn't in the
   repo; substituted with a small inline dataset of the same two-column
   shape (concen, absorb) so the same PROC REG steps and options run
   unmodified. */

data assay;
	input concen absorb;
	datalines;
0.04883 0.017
0.04883 0.018
0.19531 0.121
0.19531 0.124
0.39063 0.206
0.39063 0.215
0.78125 0.377
0.78125 0.374
1.5625  0.614
1.5625  0.609
3.125   0.984
3.125   0.999
6.25    1.452
6.25    1.440
12.5    1.893
12.5    1.887
;
run;

data assay;
	set assay;
	concen = log(concen);
	label concen = 'ln(Conc of DNase)'
		  absorb = 'Optical Density';
run;

** Simple Regression: Y = b_0 + b1*X;
* Option p: show predicted y values;
proc reg data=assay simple;
	model absorb = concen / p;
run;

* Option clm: confidence interval;
* Option cli: prediction interval;
proc reg data=assay simple;
	model absorb = concen / clm cli;
run;
