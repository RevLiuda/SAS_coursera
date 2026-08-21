* the shipped runner sends only script text (no data files), so
  PG1.NP_SUMMARY (read here via LIBNAME to local disk in the original
  script) is replaced with the same small mock dataset used in
  t002_np_summary_stats, built inline via DATALINES;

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

/* variant 1.0
output name of park with max value of acres */
proc sort data=ds1 out= ds2(keep=Acres ParkName );
	by descending Acres;
run;

/* variant 2.0*/
proc sql;
	create table ds3 as select Acres,ParkName from ds1 having Acres=max(Acres);
quit;

proc print data=ds2; run;
proc print data=ds3; run;
