libname Projet ".";

/* Import table game_skater_stats */
 data PROJET.game_skater_stats;
          %let _EFIERR_ = 0; /* set the ERROR detection macro variable */
          infile datalines delimiter = ',' MISSOVER DSD lrecl=32767 firstobs=2 ;
             informat game_id $10. ;
             informat player_id $9. ;
             informat team_id $3. ;
             informat timeOnIce $6.;
             informat assists $2. ;
             informat goals $2. ;
             informat shots $3.;
             informat hits $3.;
             informat powerPlayGoals $3.;
             informat powerPlayAssists $3.;
             informat penaltyMinutes $3.;
             informat faceOffWins $3.;
             informat faceoffTaken $3.;
             informat takeaways $3.;
             informat giveaways $3.;
             informat shortHandedGoals $3.;
             informat shortHandedAssists $3.;
             informat blocked $3.;
             informat plusMinus $3.;
             informat evenTimeOnIce $5.;
             informat shortHandedTimeOnIce $5.;
             informat powerPlayTimeOnIce $5.;
          ;
          input
          	game_id  $
          	player_id  $
          	team_id  $
          	timeOnIce  $
          	assists  $
          	goals  $
          	shots  $
          	hits  $
          	powerPlayGoals  $
          	powerPlayAssists  $
          	penaltyMinutes  $
          	faceOffWins  $
          	faceoffTaken  $
          	takeaways  $
          	giveaways  $
          	shortHandedGoals  $
          	shortHandedAssists  $
          	blocked  $
          	plusMinus  $
          	evenTimeOnIce  $
          	shortHandedTimeOnIce  $
          	powerPlayTimeOnIce  $
          ;
          if _ERROR_ then call symputx('_EFIERR_',1);  /* set ERROR detection macro variable */
datalines;
"game_id","player_id","team_id","timeOnIce","assists","goals","shots","hits","powerPlayGoals","powerPlayAssists","penaltyMinutes","faceOffWins","faceoffTaken","takeaways","giveaways","shortHandedGoals","shortHandedAssists","blocked","plusMinus","evenTimeOnIce","shortHandedTimeOnIce","powerPlayTimeOnIce"
"2017020586","8476873","20",984,0,0,1,2,0,0,0,5,11,1,1,0,0,0,0,739,158,87
"2017020625","8476873","20",783,0,1,5,0,0,0,0,6,12,0,0,0,0,0,1,535,74,174
"2017020506","8476873","20",904,0,0,0,0,0,0,0,5,9,0,0,0,0,1,0,672,112,120
"2015020606","8476853","10",1563,0,0,3,0,0,0,0,0,0,0,0,0,0,2,0,1417,116,30
"2017020001","8476853","10",1101,1,0,3,0,0,1,4,0,0,0,0,0,0,0,0,724,204,173
"2016020933","8476853","10",1258,0,0,1,3,0,0,2,0,0,1,1,0,0,1,-2,1171,75,12
"2015020606","8475172","10",1156,1,0,5,2,0,1,0,13,20,0,0,0,0,0,0,1012,17,127
"2017020001","8475172","10",837,1,1,4,1,1,0,2,4,7,0,0,0,0,2,2,689,0,148
"2016020933","8475172","10",935,0,0,3,0,0,0,0,5,11,3,1,0,0,0,-1,861,0,74
"2015020346","8475208","5",1090,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,1044,0,46
"2016021020","8475208","5",1555,0,0,4,0,0,0,0,0,0,0,0,0,0,1,0,1330,169,56
"2015020981","8475208","5",1131,0,0,1,2,0,0,0,0,0,0,0,0,0,1,1,1071,60,0
"2017020221","8477461","25",821,0,0,1,0,0,0,2,0,1,0,1,0,0,0,0,808,0,13
"2017020986","8477461","25",561,1,0,1,1,0,0,0,0,0,0,1,0,0,1,1,561,0,0
"2017021046","8477461","25",623,0,0,0,1,0,0,0,0,0,0,0,0,0,0,0,544,79,0
"2016020298","8471682","26",749,0,0,0,1,0,0,0,0,0,0,1,0,0,0,-1,698,0,51
"2016020531","8471682","26",755,0,0,1,2,0,0,0,0,0,0,0,0,0,0,1,755,0,0
"2016020650","8471682","26",652,0,0,2,0,0,0,0,0,0,2,0,0,0,1,0,641,0,11
"2016021020","8477240","5",315,0,0,0,0,0,0,0,1,2,0,0,0,0,1,-1,229,86,0
"2016020884","8477240","5",624,0,0,0,1,0,0,0,7,9,0,0,0,0,0,0,407,217,0
"2017020853","8477240","5",472,0,0,0,2,0,0,0,2,9,0,0,0,0,0,-1,358,114,0
"2017021124","8476457","22",1546,0,0,0,4,0,0,0,0,0,1,0,0,0,0,2,1480,66,0
"2015020981","8476457","1",1362,0,0,0,0,0,0,0,0,0,0,1,0,0,0,1,1020,342,0
"2017021076","8476457","22",1064,0,0,1,4,0,0,0,0,0,0,0,0,0,3,-1,983,81,0
"2016020716","8477505","29",990,1,0,1,1,0,0,0,10,17,1,0,0,0,1,1,940,50,0
"2017021066","8477505","29",829,3,1,2,0,1,1,0,4,6,0,0,0,0,0,1,653,54,122
"2017020699","8477505","29",1033,0,0,1,0,0,0,0,2,4,1,0,0,0,1,0,821,119,93
"2017020001","8480158","10",994,1,0,1,1,0,0,2,0,0,0,1,0,0,1,2,820,156,18
"2017020046","8480158","10",826,0,0,0,2,0,0,0,0,0,0,1,0,0,1,-3,717,109,0
"2017020063","8480158","10",831,0,0,1,2,0,0,0,0,0,0,1,0,0,0,1,817,14,0
"2017020482","8474625","1",657,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,657,0,0
"2016020283","8474625","6",665,0,0,3,5,0,0,0,0,0,1,1,0,0,0,-1,555,0,110
"2015020693","8474625","6",810,0,1,3,1,0,0,0,0,0,0,3,0,0,0,-1,810,0,0
"2017020728","8474018","9",1035,1,0,1,1,0,0,0,0,1,0,0,0,0,3,0,912,0,123
"2016020991","8474018","9",415,0,0,0,0,0,0,4,0,0,0,0,0,0,1,1,409,0,6
"2017020736","8474018","9",933,0,0,1,2,0,0,0,1,1,1,0,0,0,0,-1,763,0,170
"2015020392","8475749","8",580,1,0,1,0,0,0,0,0,0,0,0,0,0,0,1,567,0,13
"2015020737","8475749","53",635,0,0,3,0,0,0,0,0,0,0,0,0,0,1,0,635,0,0
"2015020375","8475749","8",322,0,0,0,2,0,0,0,0,0,0,0,0,0,0,-1,322,0,0
"2017020288","8476020","26",517,0,0,0,3,0,0,0,3,8,0,0,0,0,0,0,427,90,0
;
run;

/* recodage des valeurs manquantes */ 
data PROJET.game_skater_stats;
	set PROJET.game_skater_stats;
	array char _character_;
	array num _numeric_ ;  
 	do over CHAR; 
    	if CHAR="NA" then call missing(CHAR);
	end;
run;

/* conversion des champs en format numérique */
data PROJET.game_skater_stats (DROP = timeOnIce assists goals shots hits powerPlayGoals powerPlayAssists penaltyMinutes faceOffWins faceoffTaken takeaways giveaways shortHandedGoals shortHandedAssists blocked plusMinus evenTimeOnIce shortHandedTimeOnIce powerPlayTimeOnIce);
	set PROJET.game_skater_stats;
	new_timeOnIce = input(timeOnIce, best12.) ; 
	new_assists = input(assists, best12.) ; 
	new_goals = input(goals, best12.);
	new_shots = input(shots, best12.);
	new_hits = input(hits, best12.);
	new_powerPlayGoals = input(powerPlayGoals, best12.);
	new_powerPlayAssists = input(powerPlayAssists, best12.);
	new_penaltyMinutes = input(penaltyMinutes, best12.);
	new_faceOffWins = input(faceOffWins, best12.);
	new_faceoffTaken = input(faceoffTaken, best12.);
	new_takeaways = input(takeaways, best12.);
	new_giveaways = input(giveaways, best12.);
	new_shortHandedGoals = input(shortHandedGoals, best12.);
	new_shortHandedAssists = input(shortHandedAssists, best12.);
	new_blocked = input(blocked, best12.);
	new_plusMinus = input(plusMinus, best12.);
	new_evenTimeOnIce = input(evenTimeOnIce, best12.);
	new_shortHandedTimeOnIce = input(shortHandedTimeOnIce, best12.);
	new_powerPlayTimeOnIce = input(powerPlayTimeOnIce, best12.);
run; 

/* on remplace les 0 par 1 dans les colonnes new_timeOnIce shortHandedTimeOnIce et powerPlayTimeOnIce */
data PROJET.game_skater_stats2 (DROP = new_timeOnIce new_shortHandedTimeOnIce new_powerPlayTimeOnIce);
   set PROJET.game_skater_stats;
   attrib 
   timeOnIce format = best12.
   shortHandedTimeOnIce format= best12.
   powerPlayTimeOnIce format= best12.
   ;
   if new_timeOnIce = 0 then timeOnIce = 1;
   else timeOnIce = new_timeOnIce;
   if new_shortHandedTimeOnIce = 0 then shortHandedTimeOnIce = 1 ;
   else shortHandedTimeOnIce = new_shortHandedTimeOnIce ;
   if new_powerPlayTimeOnIce = 0 then powerPlayTimeOnIce = 1 ;
   else powerPlayTimeOnIce = new_powerPlayTimeOnIce ;
run ;

/* on ramène les données au temps de jeu en heure */
data PROJET.game_skater_stats3;
	set PROJET.game_skater_stats2;
	attrib
	assists_pertime_hour format=best12.
	goals_pertime_hour format=best12.
	shots_pertime_hour format=best12.
	hits_pertime_hour format=best12.
	powerPlayGoals_pertime_hour format=best12.
	powerPlayAssists_pertime_hour format=best12.
	faceOffWins_pertime_hour format=best12.
	faceoffTaken_pertime_hour format=best12.
	takeaways_pertime_hour format=best12.
	giveaways_pertime_hour format=best12.
	shortHandedGoals_pertime_hour format=best12.
	shortHandedAssists_pertime_hour format=best12.
	blocked_pertime_hour format=best12.
	;
	assists_pertime_hour = (new_assists/timeOnIce)*60*60 ; 
	goals_pertime_hour = (new_goals/timeOnIce)*60*60;
	shots_pertime_hour = (new_shots/timeOnIce)*60*60;
	hits_pertime_hour = (new_hits/timeOnIce)*60*60;
	powerPlayGoals_pertime_hour = (new_powerPlayGoals/powerPlayTimeOnIce)*60*60;
	powerPlayAssists_pertime_hour = (new_powerPlayAssists/powerPlayTimeOnIce)*60*60;
	faceOffWins_pertime_hour = (new_faceOffWins/timeOnIce)*60*60;
	faceoffTaken_pertime_hour = (new_faceoffTaken/timeOnIce)*60*60;
	takeaways_pertime_hour = (new_takeaways/timeOnIce)*60*60;
	giveaways_pertime_hour = (new_giveaways/timeOnIce)*60*60;
	shortHandedGoals_pertime_hour = (new_shortHandedGoals/shortHandedTimeOnIce)*60*60;
	shortHandedAssists_pertime_hour = (new_shortHandedAssists/shortHandedTimeOnIce)*60*60;
	blocked_pertime_hour = (new_blocked/timeOnIce)*60*60;
run;
