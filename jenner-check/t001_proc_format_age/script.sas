/* Adapted from 015.sas (data-mining-with-SAS) - self-defined PROC FORMAT
   value ranges applied to an inline "person" dataset, unchanged from the
   original except for dropping the unrelated dt.* library blocks above it
   in the source file. */
data person;
	input Name $ Age;
cards;
John 10
Jane 20
Joseph 67
Joshua 16
Jenny 5
Jacob 33
Joy 55
Jesse .
Jake 105
;
run;
proc format;
	value agefmt
		low-<13 = "Child"
		13-<20 = "Teenage"
		20-<65 = "Adult"
		65-high = "Senior"
		other = "Unknown";
run;
data person;
	set person;
	format age agefmt.;
run;
proc print data=person;
run;
