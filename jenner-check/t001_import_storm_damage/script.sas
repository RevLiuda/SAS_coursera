***********************************************************;
*  Importing a Comma-Delimited (CSV) File                 *;
***********************************************************;
*  Syntax and Example                                     *;
*                                                         *;
*    PROC IMPORT DATAFILE="path/filename.csv" DBMS=CSV    *;
*  				  OUT=output-table <REPLACE>;             *;
*        <GUESSINGROWS=n|MAX>;                            *;
*    RUN;                                                 *;
***********************************************************;

***********************************************************;
*  Demo                                                   *;
*  1) Complete the PROC IMPORT step to read               *;
*     STORM_DAMAGE.CSV and create a temporary SAS table   *;
*     named STORM_DAMAGE_IMPORT. Replace the table if it  *;
*     exists.                                             *;
*  2) Complete the PROC CONTENTS step to examine the      *;
*     properties of STORM_DAMAGE_IMPORT.                  *;
*  3) Highlight the demo program and submit the selected  *;
*     code.                                               *;
***********************************************************;

* the shipped runner sends only script text (no data files), so this
  bundle carries a slice of the repo's own data/storm_damage.csv inline
  as DATALINES, in the same Event,Date,Summary,Cost column layout that
  the PROC IMPORT step (as originally written) reads from disk;

data storm_damage_import;
	length Event $22 Summary $200;
	infile datalines dsd;
	input Event $ Date :date9. Summary $ Cost;
	format Date date9.;
	datalines;
Hurricane Hugo,21SEP1989,"Category 4 hurricane devastates South and North Carolina with ~20 foot storm surge and severe wind damage after hitting Puerto Rico and the U.S. Virgin Islands",18400000000
Hurricane Charley,13AUG2004,"Category 4 hurricane makes landfall in southwest Florida, resulting in major wind and some storm surge damage in FL, along with some damage in SC and NC.",21300000000
Hurricane Frances,03SEP2004,"Category 2 hurricane makes landfall in east-central Florida, causing significant wind, storm surge, and flooding damage in FL, GA, SC, NC, and NY.",13000000000
Hurricane Wilma,24OCT2005,"Category 3 hurricane hits SW Florida resulting in strong damaging winds and major flooding across southeastern Florida.",24500000000
Hurricane Andrew,23AUG1992,"Category 5 hurricane hits Florida and later impacts Louisiana as a category 3, destroying over 125,000 homes.",48300000000
Hurricane Sandy,30OCT2012,"Extensive damage across several northeastern states due to high wind and coastal storm surge, particularly NY and NJ.",70900000000
Hurricane Katrina,25AUG2005,"Category 3 hurricane impacts the Gulf Coast, resulting in severe storm surge damage and the failure of parts of the New Orleans levee system.",161300000000
Hurricane Irene,26AUG2011,"Category 1 hurricane made landfall over coastal NC and moved northward along the Mid-Atlantic Coast causing torrential rainfall and flooding.",15100000000
Hurricane Ike,12SEP2008,"Category 2 hurricane makes landfall in Texas, causing considerable storm surge and significant wind and flooding damage.",35100000000
Hurricane Rita,20SEP2005,"Category 3 hurricane hits the Texas-Louisiana border coastal region, creating significant storm surge and wind damage.",23900000000
;
run;

*Complete the PROC CONTENTS step;
proc contents data= storm_damage_import;
run;

proc print data= storm_damage_import; run;
