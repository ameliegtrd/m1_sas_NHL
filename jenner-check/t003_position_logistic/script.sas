libname Projet ".";

/**********************************************************************************/
/* 1 - Importation des données */
/***********************************************************************************/

/* Import de la table player_info */
data PROJET.player_info;
          %let _EFIERR_ = 0; /* set the ERROR detection macro variable */
          infile datalines delimiter = ',' MISSOVER DSD lrecl=32767 firstobs=2 ;
             informat player_id $9. ;
             informat firstName $16. ;
             informat lastName $21. ;
             informat nationality $5. ;
             informat birthCity $29. ;
             informat primaryPosition $4. ;
             informat birthDate anydtdtm40. ;
             informat birthStateProvince $4. ;
             informat height $9. ;
             informat height_cm $6. ;
             informat weight $3. ;
             informat shootsCatches $3. ;
             format player_id $9. ;
             format firstName $16. ;
             format lastName $21. ;
             format nationality $5. ;
             format birthCity $29. ;
             format primaryPosition $4. ;
             format birthDate datetime. ;
             format birthStateProvince $4. ;
             format height $9. ;
             format height_cm $6. ;
             format weight $3. ;
             format shootsCatches $3. ;
          input
                      player_id  $
                      firstName  $
                      lastName  $
                      nationality  $
                      birthCity  $
                      primaryPosition  $
                      birthDate
                      birthStateProvince  $
                      height  $
                      height_cm  $
                      weight  $
                      shootsCatches  $
          ;
          if _ERROR_ then call symputx('_EFIERR_',1);  /* set ERROR detection macro variable */
datalines;
"player_id","firstName","lastName","nationality","birthCity","primaryPosition","birthDate","birthStateProvince","height","height_cm","weight","shootsCatches"
"8475749","Christian","Thomas","CAN","Toronto","LW",1992-05-26 01:00:00,"ON","5' 9""",175.26,175,"R"
"8475172","Nazem","Kadri","CAN","London","C",1990-10-06 01:00:00,"ON","6' 0""",182.88,195,"L"
"8474625","Jimmy","Hayes","USA","Boston","RW",1989-11-21 00:00:00,"MA","6' 5""",195.58,215,"R"
"8466142","Eric","Brewer","CAN","Vernon","D",1979-04-17 01:00:00,"BC","6' 4""",193.04,216,"L"
"8477461","Remi","Elie","CAN","Cornwall","LW",1995-04-16 01:00:00,"ON","6' 1""",185.42,210,"L"
"8477505","Alexander","Wennberg","SWE","Stockholm","C",1994-09-22 01:00:00,NA,"6' 2""",187.96,196,"L"
"8474018","Christopher","DiDomenico","CAN","Toronto","LW",1989-02-20 00:00:00,"ON","5' 11""",180.34,174,"R"
"8471682","Devin","Setoguchi","CAN","Taber","RW",1987-01-01 00:00:00,"AB","6' 0""",182.88,205,"R"
"8476020","Andrew","Crescenzi","CAN","Thornhill","C",1992-07-29 01:00:00,"ON","6' 5""",195.58,207,"L"
"8475208","Brian","Dumoulin","USA","Biddeford","D",1991-09-06 01:00:00,"ME","6' 4""",193.04,207,"L"
"8476853","Morgan","Rielly","CAN","Vancouver","D",1994-03-09 00:00:00,"BC","6' 1""",185.42,215,"L"
"8476457","Adam","Larsson","SWE","Skellefteå","D",1992-11-12 00:00:00,NA,"6' 3""",190.5,210,"R"
"8469779","Keith","Aucoin","USA","Waltham","C",1978-11-06 00:00:00,"MA","5' 8""",172.72,171,"L"
"8476873","Mark","Jankowski","CAN","Hamilton","C",1994-09-13 01:00:00,"ON","6' 4""",193.04,202,"L"
"8459514","Jamal","Mayers","CAN","Toronto","RW",1974-10-24 01:00:00,"ON","6' 1""",185.42,222,"R"
"8480158","Andreas","Borgman","SWE","Stockholm","D",1995-06-18 01:00:00,NA,"6' 0""",182.88,212,"L"
"8477240","Carter","Rowney","CAN","Grand Prairie","RW",1989-05-10 01:00:00,"AB","6' 2""",187.96,200,"R"
;
run;
 
 
/* recodage des valeurs manquantes */ 
data PROJET.player_info;
	set PROJET.player_info;
	array char _character_;
	array num _numeric_ ;  
	do over CHAR; 
		if CHAR="NA" then call missing(CHAR);
	end;
run;
 
/* conversion des champs en format numérique, ajout du poids en kg et de shootsCatches en indicatrice */
data PROJET.player_info (DROP =height_cm weight);
	set PROJET.player_info;
	attrib
		new_height_cm format=best12.
		new_weight format=best12.
		weight_kg  format=best12.
		shootsCatches_ind label="1 pour gauchers et 0 pour droitiers" format=best12.
		IMC label="IMC (kg/m2)" format=best12.
	;
new_height_cm = input(height_cm, best12.) ; 
new_weight = input(weight, best12.) ;
weight_kg = input(round(weight/2.2046,0.3), best12.) ;
IMC = (weight_kg/((new_height_cm/100)**2));
/* gauchers (1) comme référence et (0) pour droitiers*/
if shootsCatches = "L" then shootsCatches_ind = 1;
else if shootsCatches = "R" then shootsCatches_ind = 0;
else shootsCatches_ind = .;
run; 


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
"2017020274","8476020","26",426,0,0,0,1,0,0,2,5,8,1,0,0,0,0,0,366,60,0
"2014020208","8466142","14",1072,0,0,0,1,0,0,2,0,0,0,0,0,0,1,1,894,127,51
"2014021039","8466142","10",1101,0,0,0,1,0,0,4,0,0,0,0,0,0,4,-1,959,142,0
"2014020253","8466142","14",1059,0,0,3,2,0,0,0,0,0,0,0,0,0,1,2,974,85,0
"2012020122","8469779","2",998,0,0,1,0,0,0,0,5,9,0,0,0,0,2,-1,760,0,238
"2012020632","8469779","2",790,0,0,2,0,0,0,0,6,15,1,0,0,0,0,0,776,0,14
"2012020161","8469779","2",532,0,0,1,1,0,0,0,4,9,0,0,0,0,0,-1,532,0,0
"2012020116","8459514","16",413,0,0,1,2,0,0,0,6,10,0,0,0,0,0,0,389,24,0
"2012020059","8459514","16",284,0,0,0,1,0,0,7,2,2,0,0,0,0,0,0,284,0,0
"2012020152","8459514","16",490,0,0,0,0,0,0,5,5,6,0,1,0,0,0,0,379,0,111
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

PROC SORT DATA=PROJET.game_skater_stats3 NODUPKEY OUT = PROJET.game_skater_stats_final;
BY game_id player_id team_id;
RUN; /* plus de doublons pour game_skater_stats */

PROC SQL;
   CREATE TABLE PROJET.player_info_final AS
   SELECT *
   FROM PROJET.player_info
   WHERE primaryPosition IS NOT NULL;
QUIT; /* aucune valeur nulle dans la colonne primaryPosition */

PROC SQL;
   CREATE TABLE PROJET.skaterStats_playerInfos AS
   SELECT skater.*, player.*
   FROM PROJET.game_skater_stats_final as skater INNER JOIN PROJET.player_info_final as player ON skater.player_id = player.player_id;
QUIT;

data PROJET.skaterstats_playerinfosC;
   set PROJET.skaterstats_playerinfos;
   ;
   if primaryPosition = 'C' then primaryPosition = 1 ;
   else primaryPosition = 0 ;
run ; 

/* table des joueurs défenseurs (D) */
data PROJET.skaterstats_playerinfosD;
   set PROJET.skaterstats_playerinfos;
   ;
   if primaryPosition = 'D' then primaryPosition = 1 ;
   else primaryPosition = 0 ;
run ; 

proc logistic data=PROJET.skaterstats_playerinfosD DESCENDING;
model primaryPosition(event='1') = timeOnIce
assists_pertime_hour
goals_pertime_hour
shots_pertime_hour
hits_pertime_hour
powerPlayGoals_pertime_hour
powerPlayAssists_pertime_hour
new_penaltyMinutes
faceOffTaken_pertime_hour
faceOffWins_pertime_hour
giveaways_pertime_hour
takeaways_pertime_hour
shortHandedGoals_pertime_hour
shortHandedAssists_pertime_hour
blocked_pertime_hour
ShootsCatches_ind
new_height_cm
IMC / SELECTION=stepwise slentry=0.05 rsquare;
run;

proc logistic data=PROJET.skaterstats_playerinfosC;
model primaryPosition(event='1') = timeOnIce
assists_pertime_hour
goals_pertime_hour
shots_pertime_hour
hits_pertime_hour
powerPlayGoals_pertime_hour
powerPlayAssists_pertime_hour
new_penaltyMinutes
faceOffTaken_pertime_hour
faceOffWins_pertime_hour
giveaways_pertime_hour
takeaways_pertime_hour
shortHandedGoals_pertime_hour
shortHandedAssists_pertime_hour
blocked_pertime_hour
ShootsCatches_ind
new_height_cm
IMC/ SELECTION=stepwise slentry=0.05 rsquare;
run;
