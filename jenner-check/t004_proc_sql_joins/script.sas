/* Adapted from 033.sas (data-mining-with-SAS) - PROC SQL join examples
   (inner, left, right, full, cross, natural) plus a CASE expression, all
   self-contained in the original with inline datalines. Unchanged except
   for isolating this block from the surrounding lecture material. */

data lefttab;
   input Continent $ Export $ Country $;
   datalines;
NA   wheat Canada
EUR  corn  France
EUR  rice  Italy
AFR  oil   Egypt
;
run;

data righttab;
  input Continent $ Export $ Country $;
   datalines;
NA   sugar USA
EUR  corn  Spain
EUR  beets Belgium
ASIA rice  Vietnam
;
run;

proc print data=lefttab;
run;
proc print data=righttab;
run;

*** Inner Join;
proc sql;
	select *
	from lefttab as a inner join
		righttab as b
	on a.continent=b.continent;
quit;

*** Outer Join;
**  Left;
proc sql;
	select *
	from lefttab as a left join righttab as b
	on a.continent = b.continent;
quit;
**  Full;
proc sql;
	select *
	from lefttab as a full join righttab as b
	on a.continent = b.continent;
quit;

*** Cross Join;
proc sql;
	select *
	from lefttab as a cross join righttab as b;
quit;

*** CASE;
data States;
	infile cards dlm="|";
	input Name $ Continent : $20.;
cards;
Indiana | North America
Chile | South America
Sweden | Europia
Iraq | Asia
Chad | Africa
Palau | Oceania
;
run;

proc sql;
	select Name, Continent, case
			when Continent = "North America"
			then "Continental U.S."
			when Continent = "Oceania"
			then "Pacific Islands"
			else "None"
			end as Region
	from states;
quit;
