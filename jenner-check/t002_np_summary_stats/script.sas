***********************************************************;
*  LESSON 2, PRACTICE 1                                   *;
*    a) Complete the PROC PRINT statement to list the     *;
*       first 20 observations in PG1.NP_SUMMARY.          *;
*    b) Add a VAR statement to include only the following *;
*       variables: Reg, Type, ParkName, DayVisits,        *;
*       TentCampers, and RVCampers. Highlight the step     *;
*       and run the selected code.                        *;
*    c) Copy the PROC PRINT step and paste it at the end  *;
*       of the program. Change PRINT to MEANS and remove  *;
*       the OBS= data set option. Modify the VAR          *;
*       statement to calculate summary statistics for     *;
*       DayVisits, TentCampers, and RVCampers.             *;
*    d) Copy the PROC MEANS step and paste it at the end  *;
*       of the program. Change MEANS to UNIVARIATE.       *;
*    e) Copy the PROC UNIVARIATE step and paste it at the *;
*       end of the program. Change UNIVARIATE to FREQ.    *;
*       Change the VAR statement to a TABLES statement to *;
*       produce frequency tables for Reg and Type.        *;
***********************************************************;

* the shipped runner sends only script text (no data files), so
  PG1.NP_SUMMARY (read here via LIBNAME to local disk in the original
  script) is replaced with a small mock dataset inline via DATALINES,
  matching NP_SUMMARY's real column layout (Reg, Type, ParkName,
  DayVisits, TentCampers, RVCampers, Acres) from this course's data
  setup program;

data ds1;
	length Reg $5 Type $29 ParkName $60;
	infile datalines dsd;
	input Reg $ Type $ ParkName $ DayVisits TentCampers RVCampers Acres;
	datalines;
A,NM,Cape Krusenstern National Monument,15000,0,0,649096.15
A,np,Kenai Fjords National Park,346534,1514,0,669650.05
A,NP,Kobuk Valley National Park,15500,0,0,1750716.16
IM,NM,Aztec Ruins National Monument,57692,0,0,318.4
IM,NP,Arches National Park,1585718,28046,18658,76678.98
IM,np,Bryce Canyon National Park,2365110,38192,62768,35835.08
IM,NP,Canyonlands National Park,776218,13513,8288,337597.83
NC,NM,Booker T Washington National Monument,22422,0,0,224.11
NC,NP,Great Smoky Mountains National Park,11312785,141634,24845,244479.39
NE,NP,Acadia National Park,3303393,3690,0,47390.13
PW,NP,Haleakala National Park,1171840,3186,0,33265.16
PW,NP,Hawaii Volcanoes National Park,1610354,6289,0,325605.24
SE,NP,Everglades National Park,636817,4879,6923,1508537.9
SE,NP,Biscayne National Park,706373,0,0,172924.07
SE,NM,Fort Matanzas National Monument,22646,0,0,298.15
;
run;

proc print data=ds1(obs=20);
	var Reg Type ParkName DayVisits TentCampers RVCampers;
run;

proc means data=ds1;
	var DayVisits TentCampers RVCampers;
run;

proc univariate data=ds1;
	var DayVisits TentCampers RVCampers Acres;
run;

proc freq data=ds1;
	tables Reg Type;
run;
